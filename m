From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php83.extensions.soap: Re-enable tests
Date: Tue, 27 Aug 2024 08:56:40 +0000
Message-ID: <337665.patch.f880a547842b@nixpkgs.nixlore.dev>
In-Reply-To: <337665@nixpkgs.nixlore.dev>
References: <337665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337665/commits/f880a547842b1e930ed8c1dbeefafb16c968acad
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the online ones were failing.
Let’s disable those using environment variable.

Also, on PHP 8.4 the tests are completely broken

    PHP Warning:  PHP Startup: Unable to load dynamic library 'soap.so' (tried: /build/php-8.4.0beta3/ext/soap/modules/soap.so (/build/php-8.4.0beta3/ext/soap/modules/soap.so: undefined symbol: php_set_session_var)

presumably because of https://github.com/php/php-src/commit/c7797fc8c0503c18791fd651f5ebdd7164b4bc48
so let’s disable them altogether there.
---
 pkgs/top-level/php-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index e85ae6dea40a..dd30950329b8 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -680,7 +680,8 @@ in {
           configureFlags = [
             "--enable-soap"
           ];
-          doCheck = stdenv.isDarwin;  # TODO: a couple tests still fail on *-linux
+          # Fails to load session functions on PHP 8.4
+          doCheck = lib.versions.majorMinor php.version != "8.4" || stdenv.isDarwin;
           internalDeps = [ php.extensions.session ];
           patches = lib.optionals (lib.versions.majorMinor php.version == "8.1") [
             # Fix tests with libxml2 2.12
@@ -712,6 +713,7 @@ in {
               excludes = [ "NEWS" ];
             })
           ];
+          env.SKIP_ONLINE_TESTS = true;
         }
         {
           name = "sockets";
