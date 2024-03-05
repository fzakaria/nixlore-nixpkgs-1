From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.baloo: fix systemd unit to actually work
Date: Tue, 05 Mar 2024 17:22:04 +0000
Message-ID: <293431.rc1513212718@nixpkgs.nixlore.dev>
In-Reply-To: <293431.rc1512374019@nixpkgs.nixlore.dev>
References: <293431@nixpkgs.nixlore.dev> <293431.rc1512374019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293431#discussion_r1513212718
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/baloo/default.nix b/pkgs/kde/frameworks/baloo/default.nix
> @@ -6,5 +6,10 @@
>  mkKdeDerivation {
>    pname = "baloo";
>  
> +  # kde-systemd-start-condition is not part of baloo

FWIW, I just checked whether Baloo 5 is affected too. It is, and the workaround is pretty much the same: https://github.com/NixOS/nixpkgs/blob/3cbf4fdc09fa89ebce4bac238e23bb90928d8bee/pkgs/development/libraries/kde-frameworks/baloo.nix#L31-L34
