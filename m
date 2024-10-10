From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Thu, 10 Oct 2024 15:01:51 +0000
Message-ID: <346463.rc1795633959@nixpkgs.nixlore.dev>
In-Reply-To: <346463.rc1794203213@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.rc1794203213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1795633959
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    "GITREV=${finalAttrs.src.rev}"
> +    "USE_SYSTEM_SDL=1"
> +  ];
> +
> +  nativeBuildInputs = [
> +    imagemagick # magick
> +    pkg-config
> +    gitMinimal

https://github.com/styluslabs/Write/blob/7110e5db87c154d28efd9507be4ab768af7403e0/syncscribble/Makefile#L79-L84

I moved the git commit hash extraction to `postFetch` and removed `gitMinimal`.
Previously I was setting GITREV directly to `${finalAttrs.rev}`, but that will break in the future if a tagged release is created by upsteam.
