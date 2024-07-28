From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 23:02:48 +0000
Message-ID: <330708.rc1694354299@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694344927@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694344927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1694354299
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    # Use setcap'd wrappers from the wrappers dir, not from the "application path".
> +    + ''
> +      substituteInPlace common/JailUtil.cpp --replace-fail \
> +        'Poco::Path(Util::getApplicationPath(), "coolmount").toString()' \
> +        'std::string("/run/wrappers/bin/coolmount")'
> +      substituteInPlace wsd/COOLWSD.cpp --replace-fail \
> +        ' forKitPath += "coolforkit";' \
> +        ' forKitPath = "/run/wrappers/bin/coolforkit";'

The code assumes absolute paths. I could come up with a patch that calls `which coolforkit` from C++ code, but it will be not exactly a trivial patch. Are we okay with such patches?

Or maybe something like accepting a `NIX_COLLABORA_COOLFORKIT` env var. Do we have anything like these in nixpkgs?
