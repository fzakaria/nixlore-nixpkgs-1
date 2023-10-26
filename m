From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 16:25:04 +0000
Message-ID: <263598.rc1373436902@nixpkgs.nixlore.dev>
In-Reply-To: <263598.patch.4239c39104b5@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.patch.4239c39104b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373436902
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5755,7 +5755,9 @@ with pkgs;
>  
>    joystickwake = callPackage ../tools/games/joystickwake { };
>  
> -  juce = darwin.apple_sdk_11_0.callPackage ../development/misc/juce { };
> +  juce = callPackage ../development/misc/juce {
> +    stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;

Might be worth introducing a `stdenv_SDK_11` or such for this. The if-then-else makes it look kind of complicated.
