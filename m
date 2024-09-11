From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] curlpp: remove deprecated curl flag
Date: Wed, 11 Sep 2024 21:36:23 +0000
Message-ID: <341259.patch.650072229d78@nixpkgs.nixlore.dev>
In-Reply-To: <341259@nixpkgs.nixlore.dev>
References: <341259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341259/commits/650072229d789b6c83ef110b9e665a9680ace842
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flag did not work anyway:
https://github.com/curl/curl/commit/ae76ebe2d1202a09b009c9294f63c2a1bc228bd8
---
 .../curlpp/curl_8_10_build_failure.patch      | 25 +++++++++++++++++++
 pkgs/development/libraries/curlpp/default.nix |  5 ++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/curlpp/curl_8_10_build_failure.patch

diff --git a/pkgs/development/libraries/curlpp/curl_8_10_build_failure.patch b/pkgs/development/libraries/curlpp/curl_8_10_build_failure.patch
new file mode 100644
index 000000000000..c90dd96b6e7c
--- /dev/null
+++ b/pkgs/development/libraries/curlpp/curl_8_10_build_failure.patch
@@ -0,0 +1,25 @@
+diff --git a/doc/guide.tex b/doc/guide.tex
+index 12165e7..76b5c59 100644
+--- a/doc/guide.tex
++++ b/doc/guide.tex
+@@ -623,8 +623,6 @@ see the ``how to enhance cURLpp'' section.
+         cURL::CURLOPT_LOW_SPEED_TIME > LowSpeedTime;
+       typedef cURLpp::OptionTrait< long, 
+         cURL::CURLOPT_MAXCONNECTS > MaxConnects;
+-      typedef cURLpp::OptionTrait< cURL::curl_closepolicy, 
+-        cURL::CURLOPT_CLOSEPOLICY > ClosePolicy;
+       typedef cURLpp::OptionTrait< bool, 
+         cURL::CURLOPT_FRESH_CONNECT > FreshConnect;
+       typedef cURLpp::OptionTrait< bool, 
+diff --git a/include/curlpp/Options.hpp b/include/curlpp/Options.hpp
+index c705c9d..ca6fec6 100644
+--- a/include/curlpp/Options.hpp
++++ b/include/curlpp/Options.hpp
+@@ -278,7 +278,6 @@ namespace options
+ 	typedef curlpp::OptionTrait<long, CURLOPT_LOW_SPEED_LIMIT> LowSpeedLimit;
+ 	typedef curlpp::OptionTrait<long, CURLOPT_LOW_SPEED_TIME> LowSpeedTime;
+ 	typedef curlpp::OptionTrait<long, CURLOPT_MAXCONNECTS> MaxConnects;
+-	typedef curlpp::OptionTrait<curl_closepolicy, CURLOPT_CLOSEPOLICY> ClosePolicy;
+ 	typedef curlpp::OptionTrait<bool, CURLOPT_FRESH_CONNECT> FreshConnect;
+ 	typedef curlpp::OptionTrait<bool, CURLOPT_FORBID_REUSE> ForbidReuse;
+ 	typedef curlpp::OptionTrait<long, CURLOPT_CONNECTTIMEOUT> ConnectTimeout;
diff --git a/pkgs/development/libraries/curlpp/default.nix b/pkgs/development/libraries/curlpp/default.nix
index c8fe78d0462f..26f52d9dbaed 100644
--- a/pkgs/development/libraries/curlpp/default.nix
+++ b/pkgs/development/libraries/curlpp/default.nix
@@ -10,6 +10,11 @@ stdenv.mkDerivation rec {
     sha256 = "1b0ylnnrhdax4kwjq64r1fk0i24n5ss6zfzf4hxwgslny01xiwrk";
   };
 
+  patches = [
+    # https://github.com/jpbarrette/curlpp/pull/171
+    ./curl_8_10_build_failure.patch
+  ];
+
   buildInputs = [ curl ];
   nativeBuildInputs = [ cmake ];
 
