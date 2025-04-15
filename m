From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-all-reason: init at 1.2988.0
Date: Tue, 15 Apr 2025 11:00:55 +0000
Message-ID: <398686.rc2044261230@nixpkgs.nixlore.dev>
In-Reply-To: <398686.rc2044188793@nixpkgs.nixlore.dev>
References: <398686@nixpkgs.nixlore.dev> <398686.rc2044188793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398686#discussion_r2044261230
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "1.2988.0";
> +  pname = "beyond-all-reason";
> +
> +  src = fetchurl {
> +    url = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/download/v${version}/Beyond-All-Reason-${version}.AppImage";
> +    hash = "sha256-ZJW5BdxxqyrM2TJTO0SBp4BXt3ILyi77EZx73X8hqJE=";
> +  };
> +  appimageContents = appimageTools.extractType1 { inherit name src; };

This line was used in a older version of this file. It is no longer used and I will remove both `appimageContents` and therefore also `name` in the follow up commit.
