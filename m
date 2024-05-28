From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Tue, 28 May 2024 12:06:58 +0000
Message-ID: <315274.rc1617126745@nixpkgs.nixlore.dev>
In-Reply-To: <315274@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r1617126745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29400,6 +29400,9 @@ with pkgs;
>  
>    wireless-regdb = callPackage ../data/misc/wireless-regdb { };
>  
> +  windows11-fonts = (callPackage ../data/fonts/windows-fonts { }).windows11;
> +  windows10-fonts = (callPackage ../data/fonts/windows-fonts { }).windows10;

```suggestion
  inherit (callPackage ../data/fonts/windows-fonts { }) windows10-fonts windows11-fonts;
```
