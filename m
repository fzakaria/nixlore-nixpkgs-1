From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Wed, 17 Jul 2024 15:34:50 +0000
Message-ID: <327653.rc1681270648@nixpkgs.nixlore.dev>
In-Reply-To: <327653.patch.31d238110c72@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev> <327653.patch.31d238110c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#discussion_r1681270648
X-GitHub-Login: tie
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

This is not an idiomatic Nixpkgs pattern and should probably use some fallback for unknown platforms instead of throwing an error. I’m keeping it for now and will address this in subsequent code style PRs.
