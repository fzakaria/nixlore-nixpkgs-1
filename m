From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-profiler: 2.9 -> 3.0, migrate to by-name & modernize
Date: Thu, 09 May 2024 08:41:26 +0000
Message-ID: <310081.rc1595153484@nixpkgs.nixlore.dev>
In-Reply-To: <310081.rc1594283482@nixpkgs.nixlore.dev>
References: <310081@nixpkgs.nixlore.dev> <310081.rc1594283482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310081#discussion_r1595153484
X-GitHub-Login: pluiedev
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

Pretty sure the exported library also has to have the correct suffix. See https://github.com/async-profiler/async-profiler/blob/9733a08e93a23d36233f58981670355d27d55153/src/main/main.cpp#L238-L254
