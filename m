From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: fix eval
Date: Sun, 29 Oct 2023 20:19:40 +0000
Message-ID: <264224.rc1375505838@nixpkgs.nixlore.dev>
In-Reply-To: <264224.patch.5061ffb8c3f8@nixpkgs.nixlore.dev>
References: <264224@nixpkgs.nixlore.dev> <264224.patch.5061ffb8c3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264224#discussion_r1375505838
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
> @@ -40,10 +40,14 @@ stdenv.mkDerivation rec {
> [...]
>      description = "library and utilities for Linux hugepages";
>      maintainers = with maintainers; [ qyliss ];
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
> +    badPlatforms = [
> +      systems.inspect.platformPatterns.isStatic
> +      systems.inspect.patterns.isMusl
> +      systems.inspect.patterns.isAarch64

Does libhugetlbfs not work on aarch64?
The project does seem to support it.
