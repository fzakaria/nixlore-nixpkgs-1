From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lima`: 0.22.1 -> 1.0.1 (also fixes `vz`)
Date: Wed, 13 Nov 2024 20:39:53 +0000
Message-ID: <355729.rc1841131218@nixpkgs.nixlore.dev>
In-Reply-To: <355729.rc1841005693@nixpkgs.nixlore.dev>
References: <355729@nixpkgs.nixlore.dev> <355729.rc1841005693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355729#discussion_r1841131218
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -7,29 +7,34 @@
> [...]
> -  vendorHash = "sha256-P0Qnfu/cqLveAwz9jf/wTXxkoh0jvazlE5C/PcUrWsA=";
> +  passthru.updateScript = nix-update-script { };
>  
> -  nativeBuildInputs = [ makeWrapper installShellFiles ]
> +  vendorHash = "sha256-nNSBwvhKSWs6to37+RLziYQqVOYfvjYib3fRRALACho=";
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles patchelf ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcrun sigtool ];

Not sure at this point. I saw it complaining about it missing in a build, but at least with the latest SDK, I don't see it anymore. I will remove it.
