From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] libuv: expose 'toDisable' from nix
Date: Fri, 10 Nov 2023 18:41:08 +0000
Message-ID: <266241.rc1389752221@nixpkgs.nixlore.dev>
In-Reply-To: <266241.patch.cc0459249ef1@nixpkgs.nixlore.dev>
References: <266241@nixpkgs.nixlore.dev> <266241.patch.cc0459249ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266241#discussion_r1389752221
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "1.46.0";
>    pname = "libuv";
>  
> +  __structuredAttrs = true;

The package's log and outputs have to be diffed on all supported platforms (linux and darwin and static on them) when enabling structuredAttrs because there may be hooks and platform specific hooks which don't work with it.

Alternative is to put `disabledTests` in to `passthru`
