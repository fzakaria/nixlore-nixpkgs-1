From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 18:42:03 +0000
Message-ID: <265783.c1817942302@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1817942302
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one more fix: on fiddling with it, I just ran into one annoyance: with a config that doesn't explicitly set anything in `ldap` (applies to `sync` too), I get this:
```
error: The option `virtualisation.vmVariant.services.bitwarden-directory-connector.ldap' is used but not defined.
```
We can fix that by setting a default value of `{}` on the entire submodule option like so:
```diff
diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
index 58837aa9eb2a..8e5be651d119 100644
--- a/nixos/modules/services/security/bitwarden-directory-connector.nix
+++ b/nixos/modules/services/security/bitwarden-directory-connector.nix
@@ -32,6 +32,7 @@ in {
 
     ldap = mkOption {
       description = lib.mdDoc "Options to configure the LDAP connection.";
+      default = {};
       type = types.submodule ({
         config,
         options,
@@ -101,6 +102,7 @@ in {
 
     sync = mkOption {
       description = lib.mdDoc "Options to configure what gets synced.";
+      default = {};
       type = types.submodule ({
         config,
         options,
```
