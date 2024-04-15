From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 18:12:26 +0000
Message-ID: <303846.rc1566249201@nixpkgs.nixlore.dev>
In-Reply-To: <303846.rc1566225193@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.rc1566225193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1566249201
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -37,6 +39,10 @@ python3.pkgs.buildPythonApplication rec {
>      hidapi=${ hidapi }/lib/
>      test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
>      sed -i -e "s|libhidapi|$hidapi/libhidapi|" src/hhd/controller/lib/hid.py
> +
> +    # The generated udev rules point to /bin/chroot, which does not exist in NixOS
> +    chmod=${ coreutils }/bin/chmod

IDK if it matters.  Just suggesting to use it here because it was already in there.

(I think I chose it originally because it's a small dependency and I'd used it before to access POSIX commands.)
