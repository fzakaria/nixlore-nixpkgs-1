From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: fix eval
Date: Mon, 30 Oct 2023 08:19:06 +0000
Message-ID: <264224.rc1375828047@nixpkgs.nixlore.dev>
In-Reply-To: <264224.patch.5061ffb8c3f8@nixpkgs.nixlore.dev>
References: <264224@nixpkgs.nixlore.dev> <264224.patch.5061ffb8c3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264224#discussion_r1375828047
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -40,10 +40,14 @@ stdenv.mkDerivation rec {
>    installTargets = [ "install" "install-docs" ];
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64);

This should still be marked broken, and aarch64 checked for in nvme-cli, IMO.  There's a difference in semantics between `broken` and `platforms` that comes down to "it's supposed to work, but doesn't" vs "it isn't supposed to work".
