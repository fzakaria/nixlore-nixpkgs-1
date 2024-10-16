From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Wed, 16 Oct 2024 10:54:48 +0000
Message-ID: <346463.rc1802875099@nixpkgs.nixlore.dev>
In-Reply-To: <346463.rc1794203213@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.rc1794203213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1802875099
X-GitHub-Login: Atemu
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

Well, the git processes wouldn't have a way to access the git state, so there's no point in having it.

What you could do here and what would be slightly preferable to the postFetch hack would be to have an updater script which produces a set of data which includes tagged version, hash rev and rev count which you'd simply import to use in the drv.

That's really a cherry on top thing though, this will work just fine.
