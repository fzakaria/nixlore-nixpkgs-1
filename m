From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: build with correct passwd path
Date: Thu, 02 May 2024 11:13:35 +0000
Message-ID: <308325.rc1587461832@nixpkgs.nixlore.dev>
In-Reply-To: <308325.rc1587274846@nixpkgs.nixlore.dev>
References: <308325@nixpkgs.nixlore.dev> <308325.rc1587274846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308325#discussion_r1587461832
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -96,6 +96,10 @@ stdenv.mkDerivation {
>  
>    ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null}= [ "-laudit" ] ++ lib.optionals withKerberos [ "-lkeyutils" ];
>  
> +  # openssh calls passwd to allow the user to reset an expired password, but nixos
> +  # doesn't ship it at /usr/bin/passwd.
> +  PATH_PASSWD_PROG = "/run/wrappers/bin/passwd";

Ah, I was wondering about that. Is there any way to determine that we're on nixos specifically, not just Linux? Again - unlikely that a non-nixos Linux user would be running openssh; but...
