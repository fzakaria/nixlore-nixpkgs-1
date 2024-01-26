From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Fri, 26 Jan 2024 09:27:43 +0000
Message-ID: <283701.rc1467408760@nixpkgs.nixlore.dev>
In-Reply-To: <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1467408760
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnium/default.nix b/pkgs/development/web/insomnium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    if stdenv.isDarwin then "${name}.signed.dmg" else "${name}.AppImage";
> +
> +  src = pkgs.fetchurl {
> +    url =
> +      "https://github.com/ArchGPT/insomnium/releases/download/core%40${version}/${filename}";
> +    sha256 = if stdenv.isDarwin then
> +      "sha256-OlYfoNNBPSMYDVSIsANKW7yy1DPkYA4x0ALgyipS2d8="
> +    else

I don't think it's fair to assume that `!stdenv.isDarwin` is `stdenv.Linux && stdenv.x86_64` (or even `stdenv.isLinux`). I'd prefer a proper distinction as in the following:

https://github.com/NixOS/nixpkgs/blob/782e77866f7c36de4e208b04894f2ed4f6ad8fb0/pkgs/applications/science/biology/blast/bin.nix#L18-L33
