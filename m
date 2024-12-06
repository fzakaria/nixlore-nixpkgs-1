From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Fri, 06 Dec 2024 12:05:34 +0000
Message-ID: <279545.rc1873236650@nixpkgs.nixlore.dev>
In-Reply-To: <279545.patch.0b129ef14b86@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev> <279545.patch.0b129ef14b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1873236650
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zulip/package.nix b/pkgs/by-name/zu/zulip/package.nix
> @@ -1,35 +1,72 @@
> [...]
>    };
>  
> -  appimageContents = appimageTools.extractType2 {
> -    inherit pname version src;
> -  };
> +  npmDepsHash = "sha256-13Rlqa7TC2JUq6q1b2U5X3EXpOJGZ62IeF163/mTo68=";
> +
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

```suggestion
  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
```
