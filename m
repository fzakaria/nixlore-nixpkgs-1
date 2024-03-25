From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.11.0 -> 1.12.2
Date: Mon, 25 Mar 2024 13:40:45 +0000
Message-ID: <298809.rc1537617831@nixpkgs.nixlore.dev>
In-Reply-To: <298809.rc1537155330@nixpkgs.nixlore.dev>
References: <298809@nixpkgs.nixlore.dev> <298809.rc1537155330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298809#discussion_r1537617831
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

I'll fix this patch to match nixpkgs conventions but then we can decide if we want to merge this PR or not; the choices being: merge this PR which updates to 1.12.2 but guarantees we will need to manually remove the patch after the next version is released or alternatively holding off on updating Bruno in nixpkgs in hopes that 1.12.3 follows quickly with no need for the patch.
