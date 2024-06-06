From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 13:31:54 +0000
Message-ID: <317646.rc1629546268@nixpkgs.nixlore.dev>
In-Reply-To: <317646.rc1629535827@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev> <317646.rc1629535827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#discussion_r1629546268
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -47,6 +48,7 @@
>  , odbcPackages ? [ unixODBC ]
>  , opensslPackage ? openssl
>  , wxPackages ? [ libGL libGLU wxGTK xorg.libX11 wrapGAppsHook3 ]
> +, patchShell ? true

I think the only users of those options are the sibling `24.nix`, `25.nix` files?

I can't see a good way to check the versions directly, other than using the major-version nix files themselves.

i.e. `25.nix` specifies `version = "25.3.2.12";`.
