From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Mon, 01 Jul 2024 21:20:04 +0000
Message-ID: <288931.rc1661553150@nixpkgs.nixlore.dev>
In-Reply-To: <288931.patch.35a5615fa262@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev> <288931.patch.35a5615fa262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#discussion_r1661553150
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +        with stdenv.hostPlatform;
> +        if isx86_64 then
> +          "x86_64"
> +        else if isAarch64 then
> +          "arm64"
> +        else
> +          throw "${pname}-${version} does not support ${parsed.cpu.arch} architecture";
> +    in

~~Can you move this `let arch = ...; in` to line 10 (before `stdenv.mkDerivation rec {`)?~~

~~I understand you wanted to keep it scoped right. But in nixpkgs this is unusual, these kind of 'let .. in' are usually kept before `stdenv.mkDerivation`.~~
~~To let the formatter format it right, I suggest you make it a single line and let the formatter adjust it for you. The formatter is not opinionated on line breaks.~~

~~This will make `buildPhase` more readable.~~
