From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 18:17:00 +0000
Message-ID: <303846.rc1566254485@nixpkgs.nixlore.dev>
In-Reply-To: <303846.rc1566239418@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev> <303846.rc1566239418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#discussion_r1566254485
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -37,6 +38,10 @@ python3.pkgs.buildPythonApplication rec {
>      hidapi=${ hidapi }/lib/

Ahh no, I meant the other way. 🙃 

Leave your comment where it is and move my comment inside the block:


```nix
postPatch = ''
  # handheld-daemon contains a fork of the python module `hid`, so this hook
  # is borrowed from the `hid` derivation.
  hidapi=${ hidapi }/lib/
  test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
  sed -i -e "s|libhidapi|$hidapi/libhidapi|" src/hhd/controller/lib/hid.py

  # The generated udev rules point to /bin/chroot, which does not exist in NixOS
  chmod=${ toybox }/bin/chmod
  sed -i -e "s|/bin/chmod|$chmod|" src/hhd/controller/lib/hide.py
'';
```
