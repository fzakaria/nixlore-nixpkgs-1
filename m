From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-tasks: init at 0-unstable-2024-04-30
Date: Sun, 21 Apr 2024 21:42:42 +0000
Message-ID: <305008.rc1573926630@nixpkgs.nixlore.dev>
In-Reply-To: <305008.rc1571002180@nixpkgs.nixlore.dev>
References: <305008@nixpkgs.nixlore.dev> <305008.rc1571002180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305008#discussion_r1573926630
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-tasks/package.nix b/pkgs/by-name/co/cosmic-tasks/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    darwin.apple_sdk.frameworks.Metal
> +    darwin.apple_sdk.frameworks.QuartzCore
> +    darwin.apple_sdk.frameworks.Security
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  postFixup = ''

> Just remove the wrap program and this will be good to go.

We do need this patch, right ? (otherwise it does crash at runtime).
Do you suggest changing the `wrapProgram` to something else ?
