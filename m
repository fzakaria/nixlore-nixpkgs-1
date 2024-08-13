From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: fix cross build
Date: Tue, 13 Aug 2024 10:43:29 +0000
Message-ID: <334339.rc1715078362@nixpkgs.nixlore.dev>
In-Reply-To: <334339.rc1715071716@nixpkgs.nixlore.dev>
References: <334339@nixpkgs.nixlore.dev> <334339.rc1715071716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334339#discussion_r1715078362
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
> @@ -62,7 +62,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cpu = platform:
> +      let name = platform.parsed.cpu.name;
> +      in ({ "x86_64" = "x64";
> +            "i686" = "x86";
> +            "arm" = "arm";
> +            "aarch64" = "arm64";
> +          }.${platform.parsed.cpu.name}
> +        or (throw "no entry for cpu: ${name}"));

sure
