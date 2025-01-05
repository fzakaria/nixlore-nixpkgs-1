From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: 20240203-110809-5046fc22 -> 0-unstable-2025-01-03
Date: Sun, 05 Jan 2025 10:42:08 +0000
Message-ID: <370838.rc1903243608@nixpkgs.nixlore.dev>
In-Reply-To: <370838.rc1903197133@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev> <370838.rc1903197133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838#discussion_r1903243608
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -137,33 +117,13 @@ rustPlatform.buildRustPackage rec {
>  
>    passthru = {
>      # the headless variant is useful when deploying wezterm's mux server on remote severs
> -    headless = rustPlatform.buildRustPackage {
> -      pname = "${pname}-headless";
> +    headless = import ./headless.nix {

Should be equivalent, I am not using `callPackage` or anything.
