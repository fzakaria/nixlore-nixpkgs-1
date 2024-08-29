From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teams-for-linux: 1.4.27 -> 1.9.5
Date: Thu, 29 Aug 2024 00:34:04 +0000
Message-ID: <337868.rc1735428269@nixpkgs.nixlore.dev>
In-Reply-To: <337868.patch.3ff5f76c247c@nixpkgs.nixlore.dev>
References: <337868@nixpkgs.nixlore.dev> <337868.patch.3ff5f76c247c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337868#discussion_r1735428269
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    ]
> +    ++ lib.optionals (stdenvNoCC.isLinux) [
> +      copyDesktopItems
> +    ];
> +
> +  env = {
> +    # disable code signing on Darwin
> +    CSC_IDENTITY_AUTO_DISCOVERY = lib.optionalString stdenvNoCC.isDarwin "false";

No harm in setting this on other platforms, where it's a no-op.
```suggestion
    CSC_IDENTITY_AUTO_DISCOVERY = "false";
```
