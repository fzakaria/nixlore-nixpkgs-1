From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avidemux: fix build against x265 4.1
Date: Sun, 09 Feb 2025 13:48:37 +0000
Message-ID: <376912.rc1948110857@nixpkgs.nixlore.dev>
In-Reply-To: <376912.patch.4b19f0fa2ea2@nixpkgs.nixlore.dev>
References: <376912@nixpkgs.nixlore.dev> <376912.patch.4b19f0fa2ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376912#discussion_r1948110857
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avidemux/package.nix b/pkgs/by-name/av/avidemux/package.nix
> @@ -48,7 +46,7 @@
>    withPlugins ? true,
>  }:
>  
> -assert withQT -> qttools != null && qtbase != null;
> +assert withQT -> libsForQt5.qttools != null && libsForQt5.qtbase != null;

Should this be like this now?

```suggestion
assert withQT -> libsForQt5 != null;
```
