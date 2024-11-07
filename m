From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: Workaround Hydra darwin build problem
Date: Thu, 07 Nov 2024 23:46:21 +0000
Message-ID: <354192.rc1833511786@nixpkgs.nixlore.dev>
In-Reply-To: <354192.rc1833178048@nixpkgs.nixlore.dev>
References: <354192@nixpkgs.nixlore.dev> <354192.rc1833178048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354192#discussion_r1833511786
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -190,6 +190,24 @@ let
>      '';
>    };
>  
> +  ninja' =
> +    if stdenv.hostPlatform.isDarwin then

The real question is whether it breaks compiling a Linux Swift on Darwin. (Probably that doesn’t quite work right now for unrelated reasons, is my guess.)

Anyway if we pin we should just pin unconditionally to match upstream.
