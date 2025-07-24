From: "ZepsiZola" <ZepsiZola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ATLauncher 3.4.38.2 -> 3.4.40.1 (Update fixes bug)
Date: Thu, 24 Jul 2025 22:26:05 +0000
Message-ID: <424680.rc2229708209@nixpkgs.nixlore.dev>
In-Reply-To: <424680.rc2214323873@nixpkgs.nixlore.dev>
References: <424680@nixpkgs.nixlore.dev> <424680.rc2214323873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424680#discussion_r2229708209
X-GitHub-Login: ZepsiZola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -24,25 +25,46 @@ let
> [...]
>      makeWrapper
> +    jdk17_headless
>    ];
> 
> +  preBuild = ''
> +    export JAVA_HOME=${jdk17_headless}
> +    export PATH=$JAVA_HOME/bin:$PATH
> +  '';

It was the only way I could find to have it build properly. And yes it was needed specifically to work with the gradle.properties patch, since that patch was done to avoid the use of the toolchainManagement stuff which I explained earlier to not be compatible with Nix since it expects gradle to be able to download a plugin from the internet to do the toolchainManagement stuff.
