From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix cross compiling
Date: Tue, 11 Jun 2024 15:44:46 +0000
Message-ID: <318935.rc1635116226@nixpkgs.nixlore.dev>
In-Reply-To: <318935.rc1634094177@nixpkgs.nixlore.dev>
References: <318935@nixpkgs.nixlore.dev> <318935.rc1634094177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318935#discussion_r1635116226
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -32,6 +32,7 @@ let
>        meson
>        ninja
>        pkg-config
> +      llvmPackages.llvm

Actually, it isn't needed for `libnixt`, it is just needed for `nixd`. You OK with the current version, where I just override the native build inputs for `nixd`? The previous version was more concise and semantically the same because of lazyness no?
