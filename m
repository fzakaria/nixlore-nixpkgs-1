From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 26 Oct 2025 10:40:05 +0000
Message-ID: <422550.c3448398178@nixpkgs.nixlore.dev>
In-Reply-To: <422550@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#issuecomment-3448398178
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 So it took me some time to iterate over various setups and properly test them out for a few days in a production settings. I've updated the module accordingly with what we discussed and I am fairly content with the result, been running this setup for two different mikrotik devices and it works well, however, there are a few things to note as well, here is everything that I did/changed:

1. Renamed `cfg.configuration` -> `cfg.settings`
2. `concatStringsSep "\\\n "` -> `escapeShellArgs`
3. Resolved the `path = [ pkgs.which ];`
  - since `mktxp` itself isn't really usable without `which` (i.e. not just within the NixOS module, but the standalone binary) I decided to add the `wrapProgram` call directly to the package definition
  - separate commit [`976a497` (#422550)](https://github.com/NixOS/nixpkgs/pull/422550/commits/976a4973770e8617d20c169c0fb1b1f8463c6a33)
4. Added missing dependency `pyyaml` to `mktxp`
  - since `mktxp` has been updated to `1.2.14` (https://github.com/NixOS/nixpkgs/commit/a014608fd6cf0e65ccb6cde6b1314d977ba9e401) there was now a missing `pyyaml` dependency that is used for loading the `credentials_file` so I've added that
  - separate commit [`7ce26d9` (#422550)](https://github.com/NixOS/nixpkgs/pull/422550/commits/7ce26d97ab93f416f766142026242cf42972474a) + also added myself as a mktxp maintainer
5. Switched from `lib.generators.toINI` to `pkgs.formats.ini`
  - the end user UX is fairly nice
  - I mostly copied the documentation strings 1:1 from the example generated config file, but I tweaked certain words where it made sense (for example instead of specifying a string of comma separated values I just changed it to a list)
  - Also added conversion for nix lists `val = [ a b c ]` to mktxp configuration comma separated lists `val="a, b, c"` https://github.com/NixOS/nixpkgs/blob/d05b8b273c64d6f3ab57e3902d7a67b97e9801cb/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix#L31
  - Like roughly 90% of the options types are trivially converted, but there are a few special edge cases where I did some special treatment, mktxp isn't completely 100% consistent unfortunately
    - `credentials_file`: mktxp uses "" to indicate no file present, which isn't a valid `path` type so I set the type to `types.nullOr types.path` and added a conversion to string for these https://github.com/NixOS/nixpkgs/blob/d05b8b273c64d6f3ab57e3902d7a67b97e9801cb/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix#L203
    - `custom_labels`: mktxp uses `Null` here to indicate emtpiness, so `types.nullOr (types.listOf types.str);` for ease of conversions https://github.com/NixOS/nixpkgs/blob/d05b8b273c64d6f3ab57e3902d7a67b97e9801cb/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix#L209
    - `ssl_ca_file`: again, mktxp uses "" to indicate emptiness, so `types.nullOr types.path;` + conversion https://github.com/NixOS/nixpkgs/blob/d05b8b273c64d6f3ab57e3902d7a67b97e9801cb/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix#L236
6. Updated prometheus mktxp test to use the new `settings` config https://github.com/NixOS/nixpkgs/blob/d05b8b273c64d6f3ab57e3902d7a67b97e9801cb/nixos/tests/prometheus-exporters.nix#L881
7. Regarding bind mounts
  - I tried a bunch of different variants of using `BindPaths` and `BindReadOnlyPaths` but it just wasn't working well, mktxp really wants a writeable target so it can create a `_mktxp.conf` even if it doesn't get used, I ultimately ended up with the same dynamic user setup but simplified it a bit + removed the `configWriteable` option since it mostly doesn't need to exist anymore

------

~~Now a have one last note, the current `1.2.14` release has a new bug -> https://github.com/akpw/mktxp/issues/266 ... I am not sure if this happens to everyone but this affected all of my setups and from my analysis it seemed like `mktxp/collector/base_collector.py` needed patching which is what this commit fixed https://github.com/akpw/mktxp/commit/7c25391d4aea8857931351c05f09805a170f423a .... So I am not sure whether we should just leave this be or change the version to an unstable one `version = "1.2.14-unstable-2025-10-12";` and use `main`. What do you think? This would be enough~~
```patch
diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index f1b5256f5..71ffbdc90 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -6,7 +6,7 @@
   which,
 }:
 let
-  version = "1.2.14";
+  version = "1.2.14-unstable-2025-10-12";
 in
 python3Packages.buildPythonApplication {
   pname = "mktxp";
@@ -16,8 +16,8 @@ python3Packages.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "akpw";
     repo = "mktxp";
-    tag = "v${version}";
-    hash = "sha256-4+0aw/r71FcVrxASco3AkYzi7zbFeiEkJB7acGdb1FQ=";
+    rev = "7c25391d4aea8857931351c05f09805a170f423a";
+    hash = "sha256-yEUSa76hduQk8DIa9w9znmCzJxba23pdoIveB12ff8E=";
   };

   nativeBuildInputs = with python3Packages; [
```
~~Or we could just include the fix patch for the time being and keep `1.2.14`.~~
**EDIT (09.11.2025)**: Upper paragraph is not relevant anymore since we updated to `1.2.15`

Thanks and have a nice day! <3
