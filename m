From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tahoe-lafs: unstable-2021-07-09 -> 1.19.0
Date: Wed, 05 Mar 2025 10:07:05 +0000
Message-ID: <387244.rc1981086673@nixpkgs.nixlore.dev>
In-Reply-To: <387244.patch.d35993a5ff6c@nixpkgs.nixlore.dev>
References: <387244@nixpkgs.nixlore.dev> <387244.patch.d35993a5ff6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387244#discussion_r1981086673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tahoe-lafs/package.nix b/pkgs/by-name/ta/tahoe-lafs/package.nix
> @@ -56,21 +25,12 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    sed -i "src/allmydata/util/iputil.py" \
> -        -es"|_linux_path = '/sbin/ifconfig'|_linux_path = '${nettools}/bin/ifconfig'|g"
> -
>      # Chroots don't have /etc/hosts and /etc/resolv.conf, so work around
>      # that.
>      for i in $(find src/allmydata/test -type f)
>      do
>        sed -i "$i" -e"s/localhost/127.0.0.1/g"

That should really be using at least subsituteInPlace --replace-warn or quiet
