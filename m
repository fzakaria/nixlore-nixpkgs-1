From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 17:58:47 +0000
Message-ID: <303846.rc1566235637@nixpkgs.nixlore.dev>
In-Reply-To: <303846.rc1566225193@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.rc1566225193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1566235637
X-GitHub-Login: toast003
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

Thanks to pointing that out, didn't realized it :sweat_smile: 

Btw are we using toolbox cause it's preferred by nixpkgs or cause it's already there? (or both idk)
