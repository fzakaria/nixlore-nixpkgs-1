From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecl: copy to cdecl-blocks, cdecl: 2.5 -> 16.3, changed upstream url
Date: Thu, 16 May 2024 21:23:48 +0000
Message-ID: <312263.rc1604057598@nixpkgs.nixlore.dev>
In-Reply-To: <312263.patch.ce95595c1f3f@nixpkgs.nixlore.dev>
References: <312263@nixpkgs.nixlore.dev> <312263.patch.ce95595c1f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312263#discussion_r1604057598
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl-blocks/package.nix b/pkgs/by-name/cd/cdecl-blocks/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +        "-Wno-error=incompatible-function-pointer-types"
> +      ]
> +    );
> +    NIX_LDFLAGS = "-lreadline";
> +  };
> +
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"

Is there a reason to not simply use the full path with `lib.getExe stdenv.cc`?
