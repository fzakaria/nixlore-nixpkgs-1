From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghbackup: init at 1.13.0
Date: Fri, 01 Nov 2024 22:48:02 +0000
Message-ID: <346918.rc1826354314@nixpkgs.nixlore.dev>
In-Reply-To: <346918.patch.1122e3a74f43@nixpkgs.nixlore.dev>
References: <346918@nixpkgs.nixlore.dev> <346918.patch.1122e3a74f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346918#discussion_r1826354314
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghbackup/package.nix b/pkgs/by-name/gh/ghbackup/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  vendorHash = null;
> +
> +  postPatch = ''
> +    # The source is a fork that has a patch applied,
> +    # but didn't rename the import. Thus we need to init
> +    # with the original package name.

Maybe you can use the original source instead and apply the two patches from the fork on top
