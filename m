From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dillo-plus: init at 3.3.0, dillong: drop
Date: Mon, 07 Oct 2024 11:12:35 +0000
Message-ID: <347054.rc1790015580@nixpkgs.nixlore.dev>
In-Reply-To: <347054.patch.b4ac8a595e12@nixpkgs.nixlore.dev>
References: <347054@nixpkgs.nixlore.dev> <347054.patch.b4ac8a595e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347054#discussion_r1790015580
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dillo-plus/package.nix b/pkgs/by-name/di/dillo-plus/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    xorg.libXdmcp
> +  ];
> +
> +  strictDeps = true;
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "DOWNLOADER_TOOL=${wget}/bin/wget"

```suggestion
    "DOWNLOADER_TOOL=${lib.getExe wget}"
```
