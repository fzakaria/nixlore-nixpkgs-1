From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Sat, 30 Dec 2023 23:46:33 +0000
Message-ID: <277811.rc1438750524@nixpkgs.nixlore.dev>
In-Reply-To: <277811.rc1438746935@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.rc1438746935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1438750524
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  buildInputs = [ jre ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    sed -i -e 's|JAVA_EXE="$YD/jre64/bin/java"|JAVA_EXE=${jdk17}/bin/java|' bin/profiler.sh

I am not so sure if this is a patch. This change is only necessary for the installation. So is the drop of `jre64` directory in the unpacked files: the original files are perfectly fine; we modify them only to fit them into Nix's ecosystem.
