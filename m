From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mobsf: init at 4.3.0
Date: Tue, 11 Mar 2025 16:34:17 +0000
Message-ID: <363017.rc1989703110@nixpkgs.nixlore.dev>
In-Reply-To: <363017.rc1987170804@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev> <363017.rc1987170804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017#discussion_r1989703110
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    pyopenssl
> +  ];
> +
> +  # Remove the beautifulsoup4 dummy package requirement
> +  pythonRemoveDeps = [ "bs4" ];
> +
> +  makeWrapperArgs = [
> +    "--set MOBSF_JADX_BINARY ${jadx}/bin/jadx"

The main program for jadx is jadx-gui, which getExe grabs, but it is the wrong exe for this use. Not sure if there is a better way to grab it, but this change as written won't work here.
