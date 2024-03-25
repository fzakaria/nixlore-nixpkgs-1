From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.11.0 -> 1.12.2
Date: Mon, 25 Mar 2024 12:08:28 +0000
Message-ID: <298809.rc1537485724@nixpkgs.nixlore.dev>
In-Reply-To: <298809.rc1537155330@nixpkgs.nixlore.dev>
References: <298809@nixpkgs.nixlore.dev> <298809.rc1537155330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298809#discussion_r1537485724
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -27,20 +27,22 @@ let
> [...]
>      owner = "usebruno";
>      repo = "bruno";
>      rev = "v${version}";
> -    hash = "sha256-Urskhzs00OEucoR17NDXNtnrcXk9h75E806Re0HvYyw=";
> +    hash = "sha256-DJFZk3yPg2YYqTy4rXXZ18slI2e3+pLk2Tk0UHH3MHk=";
> 
>      postFetch = ''
> +      patch -d $out <${./bruno-1-12-lockfile.patch}

It didn't in this case. I don't know much about `npm-lockfile-fix`, but I've tried this same build with and without the patch; the build fails with the classic package not cached error without the patch. It's the same error you can see in the logs from the auto-update attempt by r-ryantm.
