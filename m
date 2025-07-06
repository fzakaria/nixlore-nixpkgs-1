From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] jq: refresh i686 patch
Date: Sun, 06 Jul 2025 09:22:15 +0000
Message-ID: <422890.patch.01e61b76c566@nixpkgs.nixlore.dev>
In-Reply-To: <422890@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890/commits/01e61b76c5667dbe060432f4c59a80f40235fd8b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jq/jq/disable-end-of-epoch-conversion-test.patch     | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch b/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
index 570d443db12f..70917b5cfd29 100644
--- a/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
+++ b/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
@@ -1,12 +1,11 @@
 diff --git a/tests/optional.test b/tests/optional.test
-index 2623731..85bc9e9 100644
+index 77354cc..6cc7c12 100644
 --- a/tests/optional.test
 +++ b/tests/optional.test
-@@ -12,11 +12,6 @@ last(range(365 * 67)|("1970-03-01T01:02:03Z"|strptime("%Y-%m-%dT%H:%M:%SZ")|mkti
- null
- [2037,1,11,1,2,3,3,41]
+@@ -1,10 +1,5 @@
+ # See tests/jq.test and the jq manual for more information.
  
--# Regression test for #3276
+-# Regression test for #3276 (fails on mingw/WIN32)
 -fromdate
 -"2038-01-19T03:14:08Z"
 -2147483648
