From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 08 Sep 2024 23:21:22 +0000
Message-ID: <330708.rc1749392035@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1694344927@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1694344927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1749392035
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

Removed these fixups entirely as they are not required with `mount_namespaces` option enabled.
