From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Fri, 07 Feb 2025 13:42:12 +0000
Message-ID: <380092.rc1946543815@nixpkgs.nixlore.dev>
In-Reply-To: <380092.patch.f698e18f9b90@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.patch.f698e18f9b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r1946543815
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
> @@ -37,7 +37,7 @@
>    settings ? { },
>    plugins ? { },
>    flavors ? { },
> -  initLua ? null,
> +  mainLua ? null,

This will break backwards-compatibility.  I believe it would be preferable to accept either, assert they aren't both set, and emit a warning if `initLua` is set.
