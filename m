From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 16:45:46 +0000
Message-ID: <353157.rc1826600214@nixpkgs.nixlore.dev>
In-Reply-To: <353157.rc1826599284@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.rc1826599284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1826600214
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "asmc";
> +    rev = "7dda9a180031c3723e270e0b6f51f4d8b73004a9";
> +    hash = "sha256-Uk9K8m8r9stetIlUoVfBlayeDZSDvt1EmTI68W8dwso=";
> +  };
> +
> +  makeFlags = [
> +    "-C"
> +    "source/asmc"

Yeah, probably. Previously `make install` was copying headers from below that root so it felt more elegant to do it this way. I’m ambivalent. The need to sprinkle `${finalAttrs.src.name}` in `sourceRoot` always annoys me.
