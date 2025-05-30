From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/74] valijson: use a Qt5/Qt6-portable fix for the int64 truncation patch
Date: Fri, 30 May 2025 07:00:07 +0000
Message-ID: <412266.patch.5d33f39fdb18@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/5d33f39fdb18196ba95c7f563e0fe620aae76772
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toInteger() is Qt6-only; use toDouble() + static_cast/std::floor
instead, matching the version now proposed upstream.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../va/valijson/qtjson-adapter-int64.patch    | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/valijson/qtjson-adapter-int64.patch b/pkgs/by-name/va/valijson/qtjson-adapter-int64.patch
index 32d8d352dd36..c5235d0042e1 100644
--- a/pkgs/by-name/va/valijson/qtjson-adapter-int64.patch
+++ b/pkgs/by-name/va/valijson/qtjson-adapter-int64.patch
@@ -1,23 +1,32 @@
 diff --git a/include/valijson/adapters/qtjson_adapter.hpp b/include/valijson/adapters/qtjson_adapter.hpp
+index 86d6c1b..1c26fe4 100644
 --- a/include/valijson/adapters/qtjson_adapter.hpp
 +++ b/include/valijson/adapters/qtjson_adapter.hpp
-@@ -338,7 +338,7 @@
+@@ -25,6 +25,7 @@
+ 
+ #pragma once
+ 
++#include <cmath>
+ #include <optional>
+ #include <string>
+ #include <utility>
+@@ -338,7 +339,7 @@ public:
      bool getInteger(int64_t &result) const
      {
          if (m_value.isDouble()) {
 -            result = m_value.toInt();
-+            result = m_value.toInteger();
++            result = static_cast<int64_t>(m_value.toDouble());
              return true;
          }
  
-@@ -417,8 +417,8 @@
+@@ -417,8 +418,8 @@ public:
  
      bool isInteger() const
      {
 -        //toInt returns the default value (0, 1) if the value is not a whole number
 -        return m_value.isDouble() && (m_value.toInt(0) == m_value.toInt(1));
-+        //toInteger returns the default value (0, 1) if the value is not a whole number representable as qint64
-+        return m_value.isDouble() && (m_value.toInteger(0) == m_value.toInteger(1));
++        const double value = m_value.toDouble();
++        return m_value.isDouble() && (std::floor(value) == value);
      }
  
      bool isNull() const
