From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 02:01:35 +0000
Message-ID: <350817.rc1814132515@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814130500@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814130500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1814132515
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -5,9 +5,16 @@
> [...]
> +  bzip2,
> +  cmake,
>    curl,
> +  xz,
>  }:
>  
> +let
> +  isWindows = stdenv.hostPlatform.isWindows;

Definitely should have used `inherit`. It gets used so many times through the file that I just found it much tidier to shorten the form of it. If there's a strong bias against it, I don't mind restoring it. It just saved my fingers in the typing process.
