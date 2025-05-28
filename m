From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coeurl: support curl 8.13
Date: Wed, 28 May 2025 09:13:21 +0000
Message-ID: <411684.patch.ec8cd0af63a6@nixpkgs.nixlore.dev>
In-Reply-To: <411684@nixpkgs.nixlore.dev>
References: <411684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411684/commits/ec8cd0af63a624848f2eaff164a32d178088b74b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change in curl 8.13 made coeurl not work anymore. It would lead to
errors with the message “A requested feature, protocol or option was
not found built-in in this libcurl due to a build-time decision.”

This disables the offending lines which works around the issue.

This needs to be backported to 25.05.
---
 pkgs/by-name/co/coeurl/curl-8.13-support.patch | 15 +++++++++++++++
 pkgs/by-name/co/coeurl/package.nix             |  3 +++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/co/coeurl/curl-8.13-support.patch

diff --git a/pkgs/by-name/co/coeurl/curl-8.13-support.patch b/pkgs/by-name/co/coeurl/curl-8.13-support.patch
new file mode 100644
index 000000000000..0f004b3a5560
--- /dev/null
+++ b/pkgs/by-name/co/coeurl/curl-8.13-support.patch
@@ -0,0 +1,15 @@
+diff --git a/lib/request.cpp b/lib/request.cpp
+index 9e555f0..2e13811 100644
+--- a/lib/request.cpp
++++ b/lib/request.cpp
+@@ -132,10 +132,6 @@ Request::Request(Client *client, Method m, std::string url__) : url_(std::move(u
+     curl_easy_setopt(this->easy, CURLOPT_PROTOCOLS, CURLPROTO_HTTP | CURLPROTO_HTTPS);
+ #endif
+ 
+-    // enable altsvc support, which allows us to switch to http3
+-    curl_easy_setopt(this->easy, CURLOPT_ALTSVC_CTRL, CURLALTSVC_H1 | CURLALTSVC_H2 | CURLALTSVC_H3);
+-    curl_easy_setopt(this->easy, CURLOPT_ALTSVC, client->alt_svc_cache_path().c_str());
+-
+     // default to all supported encodings
+     curl_easy_setopt(this->easy, CURLOPT_ACCEPT_ENCODING, "");
+ 
diff --git a/pkgs/by-name/co/coeurl/package.nix b/pkgs/by-name/co/coeurl/package.nix
index 51651e5f0f92..ea30f78c9a0e 100644
--- a/pkgs/by-name/co/coeurl/package.nix
+++ b/pkgs/by-name/co/coeurl/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     hash = "sha256-NGplM5c/dMGSQbhKeuPOTWL8KsqvMd/76YuwCxnqNNE=";
   };
+  patches = [
+    ./curl-8.13-support.patch
+  ];
   postPatch = ''
     substituteInPlace subprojects/curl.wrap --replace '[provides]' '[provide]'
   '';
