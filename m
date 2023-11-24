From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: fix crashes due to statically linked libstdc++
Date: Fri, 24 Nov 2023 17:40:02 +0000
Message-ID: <269680.rc1404561147@nixpkgs.nixlore.dev>
In-Reply-To: <269680.patch.7c37839a447a@nixpkgs.nixlore.dev>
References: <269680@nixpkgs.nixlore.dev> <269680.patch.7c37839a447a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269680#discussion_r1404561147
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -516,6 +516,11 @@ buildStdenv.mkDerivation ({
>      LDFLAGS = "-Wl,-rpath,${placeholder "out"}/lib/${binaryName}";
>    };
>  
> +  # workaround for clang statically linking against libstdc++

Might be worth mentioning why this is a problem and needs a workaround, and/or link to the issue
