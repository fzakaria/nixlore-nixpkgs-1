From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] zulip: build package from source
Date: Sat, 07 Dec 2024 19:23:12 +0000
Message-ID: <362394.rc1874551146@nixpkgs.nixlore.dev>
In-Reply-To: <362394.patch.1d48b03ec679@nixpkgs.nixlore.dev>
References: <362394@nixpkgs.nixlore.dev> <362394.patch.1d48b03ec679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362394#discussion_r1874551146
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
> @@ -1,41 +1,78 @@
> [...]
>    };
>  
> -  appimageContents = appimageTools.extractType2 {
> -    inherit pname version src;
> -  };
> +  npmDepsHash = "sha256-13Rlqa7TC2JUq6q1b2U5X3EXpOJGZ62IeF163/mTo68=";
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

```suggestion
  env = {
    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
  };
```

No reason to introduce skew vs. the cherry-picked commit here.
