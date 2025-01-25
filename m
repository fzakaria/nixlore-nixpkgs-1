From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Sat, 25 Jan 2025 12:34:57 +0000
Message-ID: <303865.rc1929535382@nixpkgs.nixlore.dev>
In-Reply-To: <303865.rc1929534664@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev> <303865.rc1929534664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#discussion_r1929535382
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  # add fallback binaries to use if the user doesn't already have them in their PATH
> +  preInstall = ''
> +    makeWrapperArgs+=(
> +      --suffix PATH : ${
> +        lib.makeBinPath [
> +          git
> +          xdg-utils
> +        ]

Might be useful, especially since on darwin, the PATH isn't always inherited when running the program.
