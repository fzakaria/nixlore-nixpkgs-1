From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Tue, 19 Mar 2024 18:12:58 +0000
Message-ID: <297224.rc1530866019@nixpkgs.nixlore.dev>
In-Reply-To: <297224.rc1530827285@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.rc1530827285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1530866019
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -92,39 +88,65 @@ runCommand imageFileBasename
> [...]
> -  unshare --map-root-user fakeroot systemd-repart \
> -    ''${systemdRepartFlags[@]} \
> -    ${imageFileBasename}.raw \
> -    | tee repart-output.json
> -
> -  # Compression is implemented in the same derivation as opposed to in a
> -  # separate derivation to allow users to save disk space. Disk images are
> -  # already very space intensive so we want to allow users to mitigate this.

My mistake, I dropped this when I was copy-pasting from runCommand to mkDerivation
