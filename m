From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sun, 29 Mar 2026 23:00:10 +0000
Message-ID: <333546.rc3006897391@nixpkgs.nixlore.dev>
In-Reply-To: <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3006897391
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,372 @@
> [...]
> +      -Xlinker -rpath -Xlinker "@executable_path/../Frameworks" \
> +      "''${statsSwiftFiles[@]}" \
> +      -o "$buildDir/Stats"
> +
> +    runHook postBuild
> +  '';
> 
>    installPhase = ''

You could also create a wrapper script in `bin`, so that it's in PATH and can be started directly, instead of referencing the file in MacOS directory.
