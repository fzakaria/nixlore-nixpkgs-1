From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Sun, 01 Sep 2024 17:05:06 +0000
Message-ID: <338703.rc1740162922@nixpkgs.nixlore.dev>
In-Reply-To: <338703.rc1739944080@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev> <338703.rc1739944080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#discussion_r1740162922
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -50,7 +50,7 @@
>    coreutils,
>  
>    # command line arguments which are always set e.g "--disable-gpu"
> -  commandLineArgs ? "",
> +  commandLineArgs ? "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'",

Yeh I think maybe better to move into the derivation to avoid unexpected changes if people override the commandLineArga in the future :)
