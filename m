From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Thu, 17 Jul 2025 21:00:06 +0000
Message-ID: <368598.rc2214293573@nixpkgs.nixlore.dev>
In-Reply-To: <368598.patch.eb46cade2ea1@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev> <368598.patch.eb46cade2ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#discussion_r2214293573
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
> @@ -6,7 +6,14 @@
> [...]
>  import sys
> 
> +if len(sys.argv) < 2:
> +    print("Pass a GitHub token as the first parameter to this script to avoid rate limits")
> +    GITHUB_TOKEN = None
> +else:
> +    GITHUB_TOKEN = sys.argv[1]
> +

Could this improvement be in a separate PR?
