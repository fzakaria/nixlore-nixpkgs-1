From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Tue, 16 Apr 2024 18:06:52 +0000
Message-ID: <303846.rc1567763754@nixpkgs.nixlore.dev>
In-Reply-To: <303846.rc1567690342@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.rc1567690342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1567763754
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -26,17 +26,22 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    # is borrowed from the `hid` derivation.
>      hidapi=${ hidapi }/lib/
>      test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
>      sed -i -e "s|libhidapi|$hidapi/libhidapi|" src/hhd/controller/lib/hid.py
> +
> +    # The generated udev rules point to /bin/chmod, which does not exist in NixOS
> +    chmod=${ toybox }/bin/chmod
> +    sed -i -e "s|/bin/chmod|$chmod|" src/hhd/controller/lib/hide.py

cc @AndersonTorres for https://github.com/NixOS/nixpkgs/blob/787303bccb23278777342e927d3844e4f7187ee6/pkgs/development/python-modules/hid/default.nix
