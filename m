From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.14.2-Beta
Date: Mon, 23 Sep 2024 18:44:09 +0000
Message-ID: <344015.rc1771921157@nixpkgs.nixlore.dev>
In-Reply-To: <344015.patch.581c9cc80daf@nixpkgs.nixlore.dev>
References: <344015@nixpkgs.nixlore.dev> <344015.patch.581c9cc80daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344015#discussion_r1771921157
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  inherit pname;
> +
> +  version = lib.strings.toLower ghReleaseVersion;
> +
> +  src = fetchzip {
> +    url = "${ghUrl}/releases/download/v${ghReleaseVersion}/AeroSpace-v${ghReleaseVersion}.zip";
> +    hash = "sha256-v2D/IV9Va0zbGHEwSGt6jvDqQYqha290Lm6u+nZTS3A=";
> +  };

Use `fetchFromGitHub` instead, and drop the `ghUrl` stuff; `passthru.gitUpdater` will work fine with `fetchFromGitHub`.
