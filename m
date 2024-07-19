From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Fri, 19 Jul 2024 09:48:55 +0000
Message-ID: <327653.rc1684139212@nixpkgs.nixlore.dev>
In-Reply-To: <327653.rc1681270648@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.rc1681270648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1684139212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -16,35 +15,110 @@
> [...]
> +    else if platform.isS390x then
> +      "s390x"
> +    else if platform.isRiscV64 then
> +      "riscv64"
> +    else if platform.isLoongArch64 then
> +      "loong64"
> +    else
> +      throw "unsupported cpu ${platform.uname.processor}";

It's fine to throw if we don't know the platform.
