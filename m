From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: fix eval
Date: Mon, 30 Oct 2023 08:21:19 +0000
Message-ID: <264224.rc1375832256@nixpkgs.nixlore.dev>
In-Reply-To: <264224.rc1375828047@nixpkgs.nixlore.dev>
References: <264224@nixpkgs.nixlore.dev> <264224.rc1375828047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264224#discussion_r1375832256
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -40,10 +40,14 @@ stdenv.mkDerivation rec {
>    installTargets = [ "install" "install-docs" ];
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64);

It would be nice to have a way to do that without duplicating the check. Maybe `lib.meta.brokenOn`?
