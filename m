From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow-bin: Use CUDA 12, add Jetson support
Date: Thu, 19 Sep 2024 11:53:37 +0000
Message-ID: <334996.rc1766696233@nixpkgs.nixlore.dev>
In-Reply-To: <334996.rc1765735319@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev> <334996.rc1765735319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996#discussion_r1766696233
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -38,30 +39,34 @@
>    typing-extensions,
>  }:
>  
> -# We keep this binary build for two reasons:
> +# We keep this binary build for three reasons:
>  # - the source build doesn't work on Darwin.
>  # - the source build is currently brittle and not easy to maintain
> +# - the source build doesn't work on NVIDIA Jetson platforms

Same, I think it's OK to add the note in a follow-up PR. This discussion is discoverable via git blame as long as github is online too. Besides we should be generally more aggressive about removing stale comments from code
