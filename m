From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ATLauncher 3.4.38.2 -> 3.4.40.1 (Update fixes bug)
Date: Thu, 17 Jul 2025 21:13:02 +0000
Message-ID: <424680.rc2214323873@nixpkgs.nixlore.dev>
In-Reply-To: <424680.patch.77ace9e82829@nixpkgs.nixlore.dev>
References: <424680@nixpkgs.nixlore.dev> <424680.patch.77ace9e82829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424680#discussion_r2214323873
X-GitHub-Login: GetPsyched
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

Is this needed even with the gradle.properties patch above?

Also, `jre` is being used to wrap the binary, which is v21 I think?
