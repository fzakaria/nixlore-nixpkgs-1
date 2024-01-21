From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Sun, 21 Jan 2024 15:49:23 +0000
Message-ID: <278373.rc1460957862@nixpkgs.nixlore.dev>
In-Reply-To: <278373.patch.a563b20aad7f@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.patch.a563b20aad7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1460957862
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19969,6 +19969,8 @@ with self; {
>      };
>    };
>  
> +  ParseWin32Registry = callPackage ../development/perl-modules/ParseWin32Registry { };

I recommend defining `perlPackages.ParseWin32Registry` similar to how other packages are defined in `perl-packages.nix` unless there is a specific reason for it being defined in its own .nix file.

When it is defined in perl-packages.nix, it will also be updated semi-automatically when we do mass updates.
