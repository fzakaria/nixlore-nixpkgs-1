From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: 2.9 -> 3.0, migrate to by-name & modernize
Date: Wed, 08 May 2024 16:07:15 +0000
Message-ID: <310081.rc1594283482@nixpkgs.nixlore.dev>
In-Reply-To: <310081.patch.46a3798b9932@nixpkgs.nixlore.dev>
References: <310081@nixpkgs.nixlore.dev> <310081.patch.46a3798b9932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310081#discussion_r1594283482
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/async-profiler/package.nix b/pkgs/by-name/as/async-profiler/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ jdk ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D build/bin/asprof "$out/bin/async-profiler"
> +    install -D build/lib/libasyncProfiler.so "$out/lib/libasyncProfiler.so"

```suggestion
    install -D build/lib/libasyncProfiler${stdenv.hostPlatform.extensions.sharedLibrary} -t "$out/lib/libasyncProfiler"
```

Can't test since I'm on a long distance train with poor connectivity.
