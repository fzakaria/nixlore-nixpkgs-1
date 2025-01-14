From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Tue, 14 Jan 2025 19:54:19 +0000
Message-ID: <367972.rc1915519965@nixpkgs.nixlore.dev>
In-Reply-To: <367972.rc1901318924@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.rc1901318924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1915519965
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    kdePackages.qtsvg
> +    kdePackages.qt5compat
> +  ];
> +
> +  qtWrapperArgs = [
> +    ''--prefix PATH : ${
> +      lib.makeBinPath [
> +        busybox

@sund3RRR you might have overlooked this feedback, so i ping you again; can you try with procps and iproute2? That would imo be more reasonable than a dep on an alternative coreutils impl.
