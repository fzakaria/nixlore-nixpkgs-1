From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Mon, 08 Jul 2024 15:25:59 +0000
Message-ID: <325562.rc1668849881@nixpkgs.nixlore.dev>
In-Reply-To: <325562.patch.f27707080129@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev> <325562.patch.f27707080129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#discussion_r1668849881
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -1,39 +1,158 @@
> [...]
>  let
> +  shaderc-patched = callPackage ./shaderc-patched.nix { };
> +  # The pre-zipped files in releases don't have a versioned link, we need to zip them ourselves
> +  pcsx2_patches = fetchFromGitHub {
> +    owner = "PCSX2";
> +    repo = "pcsx2_patches";
> +    rev = "b3a788e16ea12efac006cbbe1ece45b6b9b34326";
> +    sha256 = "sha256-Uvpz2Gpj533Sr6wLruubZxssoXefQDey8GHIDKWhW3s=";

```suggestion
    hash = "sha256-Uvpz2Gpj533Sr6wLruubZxssoXefQDey8GHIDKWhW3s=";
```
