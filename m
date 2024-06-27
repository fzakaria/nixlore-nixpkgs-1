From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: 2022-08-31-a0ddab6 -> <version>-unstable-2024-05-07
Date: Thu, 27 Jun 2024 15:27:18 +0000
Message-ID: <322767.rc1657345320@nixpkgs.nixlore.dev>
In-Reply-To: <322767.rc1656540126@nixpkgs.nixlore.dev>
References: <322767@nixpkgs.nixlore.dev> <322767.rc1656540126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322767#discussion_r1657345320
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/cli.nix b/pkgs/development/ocaml-modules/reason-native/cli.nix
> @@ -1,7 +1,12 @@
> [...]
> +buildDunePackage {
> +  inherit src;
>  
> -{
>    pname = "cli";
> +  version = "0.0.1-alpha-unstable-2024-05-07";
> +
> +  duneVersion = "3";

Right you are. From `pkgs/build-support/ocaml/dune.nix`:

```
let Dune =
  let dune-version = args.duneVersion or "3"; in
  { "1" = dune_1; "2" = dune_2; "3" = dune_3; }."${dune-version}"
; in
```
