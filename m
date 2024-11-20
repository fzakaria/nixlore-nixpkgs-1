From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Wed, 20 Nov 2024 14:09:46 +0000
Message-ID: <336801.rc1850384524@nixpkgs.nixlore.dev>
In-Reply-To: <336801.rc1848815467@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.rc1848815467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1850384524
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    substituteInPlace setup.py --replace-fail 'os.path.join(self.sdk_root, "usr/include/objc/runtime.h")' '"/"'
> +
> +    # Turn off clang’s Link Time Optimization, or else we can’t recognize (and link) Objective C .o’s:
> +    sed -r 's/"-flto=[^"]+",//g' -i setup.py
> +    # Fix some test code:
> +    grep -RF '"sw_vers"' | cut -d: -f1 | while IFS= read -r file ; do
> +      sed -r "s+"sw_vers"+"/usr/bin/sw_vers"+g" -i "$file"
> +    done

I agree the SDK and LTO stuff should be unnecessary. LTO was fixed with the ld64 update in https://github.com/NixOS/nixpkgs/pull/307880.

The `sw_vers` stuff might still be?
