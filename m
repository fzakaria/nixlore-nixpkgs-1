From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lima: 1.0.7 -> 1.1.1 with extracting lima-additional-guestagents
Date: Mon, 09 Jun 2025 04:30:06 +0000
Message-ID: <415093.rc2135011388@nixpkgs.nixlore.dev>
In-Reply-To: <415093.rc2134987771@nixpkgs.nixlore.dev>
References: <415093@nixpkgs.nixlore.dev> <415093.rc2134987771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415093#discussion_r2135011388
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  # It attaches entitlements with codesign and strip removes those,
> +  # voiding the entitlements and making it non-operational.
> +  dontStrip = stdenv.hostPlatform.isDarwin;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make "VERSION=v${finalAttrs.version}" "CC=${stdenv.cc.targetPrefix}cc" native

A matched file is as follows:

https://github.com/NixOS/nixpkgs/blob/0a81508bd9a411b1c08eb241f990912a3ff6f874/pkgs/by-name/ru/runc/package.nix#L47-L54

I'm not sure if these wrappings are better for this short script.
