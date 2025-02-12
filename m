From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Wed, 12 Feb 2025 07:45:15 +0000
Message-ID: <381219.rc1952131682@nixpkgs.nixlore.dev>
In-Reply-To: <381219.rc1951512720@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev> <381219.rc1951512720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#discussion_r1952131682
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -1,62 +1,74 @@
> [...]
> -    # Official checksum is published at https://github.com/xiph/flac/releases/tag/${version}
> -    hash = "sha256-bFjmnNIjSPRBuGEJK4JeWR0Lgi4QbebrDuTQXScgW3A=";
> +  src = fetchFromGitHub {
> +    owner = "xiph";
> +    repo = "flac";
> +    tag = finalAttrs.version;
> +    hash = "sha256-B6XRai5UOAtY/7JXNbI3YuBgazi1Xd2ZOs6vvLq9LIs=";
>    };

Let's not do that for two reasons:
1. Github seems to be the primary place of the source code, so that is where it will be first and foremost
2. I have yet to forget the xz incident and I hope you haven't either
