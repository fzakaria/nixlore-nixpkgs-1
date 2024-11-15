From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.curl: fixed build on darwin
Date: Fri, 15 Nov 2024 08:31:48 +0000
Message-ID: <356101.patch.35b1c5a3a321@nixpkgs.nixlore.dev>
In-Reply-To: <356101@nixpkgs.nixlore.dev>
References: <356101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356101/commits/35b1c5a3a321470b0245cd8a0d58d24955026397
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix        |  1 +
 .../r-modules/patches/curl-darwin.patch       | 63 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/r-modules/patches/curl-darwin.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 18c949e765d5..d101e4867ac1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1135,6 +1135,7 @@ let
 
     curl = old.curl.overrideAttrs (attrs: {
       preConfigure = "patchShebangs configure";
+      patches = [ ./patches/curl-darwin.patch ];
     });
 
     Cyclops = old.Cyclops.overrideAttrs (attrs: {
diff --git a/pkgs/development/r-modules/patches/curl-darwin.patch b/pkgs/development/r-modules/patches/curl-darwin.patch
new file mode 100644
index 000000000000..b02ece2ef5ee
--- /dev/null
+++ b/pkgs/development/r-modules/patches/curl-darwin.patch
@@ -0,0 +1,63 @@
+diff --git a/R/options.R b/R/options.R
+index 1879286..0e4ead3 100644
+--- a/R/options.R
++++ b/R/options.R
+@@ -1,8 +1,8 @@
+ #' List curl version and options.
+ #'
+-#' \code{curl_version()} shows the versions of libcurl, libssl and zlib and
+-#' supported protocols. \code{curl_options()} lists all options available in
+-#' the current version of libcurl.  The dataset \code{curl_symbols} lists all
++#' `curl_version()` shows the versions of libcurl, libssl and zlib and
++#' supported protocols. `curl_options()` lists all options available in
++#' the current version of libcurl.  The dataset `curl_symbols` lists all
+ #' symbols (including options) provides more information about the symbols,
+ #' including when support was added/removed from libcurl.
+ #'
+@@ -22,21 +22,23 @@ curl_options <- function(filter = ""){
+   opts[m]
+ }
+ 
+-option_table <- (function(){
+-  env <- new.env()
+-  if(file.exists("tools/option_table.txt")){
+-    source("tools/option_table.txt", env)
+-  } else if(file.exists("../tools/option_table.txt")){
+-    source("../tools/option_table.txt", env)
+-  } else {
+-    stop("Failed to find 'tools/option_table.txt' from:", getwd())
+-  }
+-
+-  option_table <- unlist(as.list(env))
+-  names(option_table) <- sub("^curlopt_", "", tolower(names(option_table)))
+-  option_table[order(names(option_table))]
+-})()
++# Remove this when RHEL-8 is EOL
++option_table_legacy <- if(.Platform$OS.type == "unix" && grepl("^7", libcurlVersion())){
++  (function(){
++    env <- new.env()
++    if(file.exists("tools/option_table.txt")){
++      source("tools/option_table.txt", env)
++    } else if(file.exists("../tools/option_table.txt")){
++      source("../tools/option_table.txt", env)
++    } else {
++      stop("Failed to find 'tools/option_table.txt' from:", getwd())
++    }
+ 
++    option_table <- unlist(as.list(env))
++    names(option_table) <- sub("^curlopt_", "", tolower(names(option_table)))
++    option_table[order(names(option_table))]
++  })()
++}
+ 
+ #' @useDynLib curl R_option_types
+ make_option_type_table <- function(){
+@@ -57,7 +59,7 @@ curl_options_list <- local({
+         structure(option_type_table$value, names = option_type_table$name)
+       } else {
+         # Fallback method: extracted from headers at build-time
+-        option_table
++        option_table_legacy
+       }
+     }
+     return(cache)
