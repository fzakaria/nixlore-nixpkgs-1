From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] linuxPackages_ham: fold into standard kernels
Date: Sun, 06 Jul 2025 12:25:18 +0000
Message-ID: <420276.rc2188230989@nixpkgs.nixlore.dev>
In-Reply-To: <420276.patch.6bb0e05e12d7@nixpkgs.nixlore.dev>
References: <420276@nixpkgs.nixlore.dev> <420276.patch.6bb0e05e12d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420276#discussion_r2188230989
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -793,7 +793,7 @@ in
>        linux_6_11_hardened = throw "linux 6.11 was removed because it has reached its end of life upstream";
>        linux_6_13_hardened = throw "linux 6.13 was removed because it has reached its end of life upstream";
>        linux_6_14_hardened = throw "linux 6.14 was removed because it has reached its end of life upstream";
> -      linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages";
> +      linux_ham = recurseIntoAttrs (packagesFor kernels.linux_latest);

Let's squash this into the original addition of the alias, so we don't have an intermediate state where it was a throw?
