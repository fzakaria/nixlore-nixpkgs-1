From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] hydra_unstable: Fix CVE-2024-32657
Date: Mon, 22 Apr 2024 14:42:55 +0000
Message-ID: <306018.rc1574881246@nixpkgs.nixlore.dev>
In-Reply-To: <306018.patch.81ae6d3689de@nixpkgs.nixlore.dev>
References: <306018@nixpkgs.nixlore.dev> <306018.patch.81ae6d3689de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306018#discussion_r1574881246
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
> @@ -205,6 +206,14 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  patches = [
> +    # CVE-2024-32657
> +    (fetchpatch2 {

```suggestion
    (fetchpatch2 {
      # <advisory url>
      name = "CVE-2024-32657.patch";
```
