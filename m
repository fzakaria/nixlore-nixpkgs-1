From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Refactor postPatch in handheld-daemon and hidapi
Date: Tue, 07 May 2024 07:20:18 +0000
Message-ID: <309530.rc1591933417@nixpkgs.nixlore.dev>
In-Reply-To: <309530.rc1591384206@nixpkgs.nixlore.dev>
References: <309530@nixpkgs.nixlore.dev> <309530.rc1591384206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309530#discussion_r1591933417
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -34,15 +34,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      --replace-fail /bin/chmod ${toybox}/bin/chmod
> +
>      # handheld-daemon contains a fork of the python module `hid`, so this hook
>      # is borrowed from the `hid` derivation.
> +    substituteInPlace src/hhd/controller/lib/hid.py \
> +      --replace-fail libhidapi ${hidapi}/lib/libhidapi
> +
>      hidapi=${hidapi}/lib/

Not sure since I did this a while ago, but iirc I just copied the substituteInPlace right on top and then changed it. 
The check that's under will still work so I think it's fine if we leave it as is
