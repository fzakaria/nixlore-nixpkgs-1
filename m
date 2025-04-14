From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rush: init module
Date: Mon, 14 Apr 2025 07:12:53 +0000
Message-ID: <398463.rc2041543677@nixpkgs.nixlore.dev>
In-Reply-To: <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
References: <398463@nixpkgs.nixlore.dev> <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398463#discussion_r2041543677
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rush.nix b/nixos/modules/programs/rush.nix
> @@ -0,0 +1,127 @@
> [...]
> +      (lib.mkIf (lib.versionAtLeast cfg.package.version "2.0") {
> +        environment.etc."rush.rc".text =
> +          lib.pipe
> +            [
> +              "# This file was created by the module `programs.rush`;"
> +              "rush 2.0"
> +              (lib.optionalString (opt.global.isDefined && cfg.global != "") "global\n${indent cfg.global}")
> +              (lib.optionals (opt.rules.isDefined && cfg.rules != { }) (

```suggestion
              (lib.optionalString (cfg.global != "") "global\n${indent cfg.global}")
              (lib.optionals (cfg.rules != { }) (
```
If these values are not empty, they are 100% defined, that check was unnecessary.
