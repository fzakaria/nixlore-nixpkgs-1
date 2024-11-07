From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: Workaround Hydra darwin build problem
Date: Thu, 07 Nov 2024 19:36:37 +0000
Message-ID: <354192.rc1833247059@nixpkgs.nixlore.dev>
In-Reply-To: <354192.rc1833178048@nixpkgs.nixlore.dev>
References: <354192@nixpkgs.nixlore.dev> <354192.rc1833178048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354192#discussion_r1833247059
X-GitHub-Login: JohnRTitor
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

Since darwin can't be cross compiled, it should function the same I believe. Though `buildPlatform` is better suited here.
