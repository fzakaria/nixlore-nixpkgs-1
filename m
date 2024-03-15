From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] go_1_20: remove; unpin depending packages, fix or mark broken
Date: Fri, 15 Mar 2024 13:54:43 +0000
Message-ID: <295077.rc1526325803@nixpkgs.nixlore.dev>
In-Reply-To: <295077.rc1526230133@nixpkgs.nixlore.dev>
References: <295077@nixpkgs.nixlore.dev> <295077.rc1526230133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295077#discussion_r1526325803
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32581,17 +32555,9 @@ with pkgs;
> [...]
> -  inherit (callPackage ../applications/networking/cluster/k3s {
> -    buildGoModule = buildGo120Module;
> -  }) k3s_1_26 k3s_1_27 k3s_1_28;
> -  inherit (callPackage ../applications/networking/cluster/k3s { }) k3s_1_29;
> -
> +  k3s_1_24 = callPackage ../applications/networking/cluster/k3s/1_24 { };
> +  k3s_1_25 = callPackage ../applications/networking/cluster/k3s/1_25 { };
> +  inherit (callPackage ../applications/networking/cluster/k3s { }) k3s_1_29 k3s_1_26 k3s_1_27 k3s_1_28;

As I had to bump K3s 1.26, 1.27 to use the newer go compiler version.

Opened a PR fixing it here: https://github.com/NixOS/nixpkgs/pull/296155

No need to make changes to K3s top-level just rebase after PR 296155 is merged.
