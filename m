From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Sun, 31 Dec 2023 11:03:48 +0000
Message-ID: <277811.rc1438865142@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1438865142
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  buildInputs = [ jre ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    sed -i -e 's|JAVA_EXE="$YD/jre64/bin/java"|JAVA_EXE=${jdk17}/bin/java|' bin/profiler.sh

Given `buildInputs` uses `jre`, should this too?

```suggestion
    sed -i -e 's|JAVA_EXE="$YD/jre64/bin/java"|JAVA_EXE=${jre}/bin/java|' bin/profiler.sh
```
