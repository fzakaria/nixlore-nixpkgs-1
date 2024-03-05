From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.baloo: fix systemd unit to actually work
Date: Tue, 05 Mar 2024 08:56:52 +0000
Message-ID: <293431.rc1512393307@nixpkgs.nixlore.dev>
In-Reply-To: <293431.rc1512374019@nixpkgs.nixlore.dev>
References: <293431@nixpkgs.nixlore.dev> <293431.rc1512374019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293431#discussion_r1512393307
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/baloo/default.nix b/pkgs/kde/frameworks/baloo/default.nix
> @@ -6,5 +6,10 @@
>  mkKdeDerivation {
>    pname = "baloo";
>  
> +  # kde-systemd-start-condition is not part of baloo

We could have the dependency in the `bin` output of baloo, and have plasma-workspace only depend on `out`.
