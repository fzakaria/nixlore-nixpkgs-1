From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhoas: fix shell completion install
Date: Tue, 16 Jul 2024 15:55:26 +0000
Message-ID: <327130.rc1679678024@nixpkgs.nixlore.dev>
In-Reply-To: <327130.patch.2354d26c6040@nixpkgs.nixlore.dev>
References: <327130@nixpkgs.nixlore.dev> <327130.patch.2354d26c6040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327130#discussion_r1679678024
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/rhoas/default.nix b/pkgs/tools/admin/rhoas/default.nix
> @@ -26,9 +26,9 @@ buildGoModule rec {
>  
>    postInstall = ''

Could you guard the shell completion code with `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)` - this will prevent build failures in cross compilation. You'll also need to add `stdenv` to the input arguments.
