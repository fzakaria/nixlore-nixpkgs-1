From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] show-midi: init at 0.8.0
Date: Fri, 19 Jan 2024 02:07:42 +0000
Message-ID: <277901.rc1458193900@nixpkgs.nixlore.dev>
In-Reply-To: <277901.rc1438892213@nixpkgs.nixlore.dev>
References: <277901@nixpkgs.nixlore.dev> <277901.rc1438892213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277901#discussion_r1458193900
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/show-midi/package.nix b/pkgs/by-name/sh/show-midi/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dt $out/share/ShowMIDI/themes Themes/*
> +
> +    mkdir -p $out/bin $out/lib/lv2 $out/lib/vst3
> +    cd Builds/LinuxMakefile/build/

+1 to pushd / popd or `cd Builds/LinuxMakefile/build/ ... cd -`. most other packages don't  exit installPhase in a different directory than it started in.
