From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Fri, 07 Jun 2024 14:09:16 +0000
Message-ID: <315409.rc1631279935@nixpkgs.nixlore.dev>
In-Reply-To: <315409.rc1629600064@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.rc1629600064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1631279935
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ossia-score/default.nix b/pkgs/applications/audio/ossia-score/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    "-llilv-0"
> +    "-lsuil-0"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cmake -DCMAKE_INSTALL_DO_STRIP=1 -DCOMPONENT=OssiaScore -P cmake_install.cmake

I don't think we can, these aren't the flags passed at CMake configure time (what cmakeFlags seems to be for), but the flags passed post-build, for installation, which are very much unrelated. e.g. this tells cmake to run the script "cmake_install.cmake" with specific parameters (specifically, we only want to install a specific part of the ossia score build tree, not the default which installs a ton of things that are not meaningful for a deployment in a Linux distro)
