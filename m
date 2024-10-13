From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] percona: update packages, init 8.4
Date: Sun, 13 Oct 2024 18:54:04 +0000
Message-ID: <346027.rc1798497186@nixpkgs.nixlore.dev>
In-Reply-To: <346027.rc1798433403@nixpkgs.nixlore.dev>
References: <346027@nixpkgs.nixlore.dev> <346027.rc1798433403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346027#discussion_r1798497186
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11089,9 +11089,15 @@ with pkgs;
> [...]
> +  # temporarily, latest LTS and Innovation release are equal
> +  percona-server_innovation = percona-server_8_4;
>    percona-server = percona-server_lts;
> -  inherit (import ../tools/backup/percona-xtrabackup pkgs) percona-xtrabackup_lts percona-xtrabackup_innovation;
> +  inherit (import ../tools/backup/percona-xtrabackup pkgs) percona-xtrabackup_8_0 percona-xtrabackup_8_4;
> +  percona-xtrabackup_lts = percona-xtrabackup_8_4;
> +  # temporarily, latest LTS and Innovation release are equal
> +  percona-xtrabackup_innovation = percona-xtrabackup_8_4;

Thanks for catching this, I did not see any announcements in just the release notes.
