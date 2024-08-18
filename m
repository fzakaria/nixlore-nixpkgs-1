From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 18 Aug 2024 16:24:17 +0000
Message-ID: <330708.rc1721012496@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694344927@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694344927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1721012496
X-GitHub-Login: SuperSandro2000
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

If the code wants absolute paths, then we hardcode them for now.

Changing c/++ code is always open for memory issues and it is usually good to avoid that if possible.

We have such envs in nixpkgs but only if it needs to be dynamic. Lets start simple here first.
