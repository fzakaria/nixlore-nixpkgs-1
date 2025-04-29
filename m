From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss_4: add `watchman` run-time dependency
Date: Tue, 29 Apr 2025 18:32:04 +0000
Message-ID: <402874.rc2067122383@nixpkgs.nixlore.dev>
In-Reply-To: <402874.patch.a48faa434fd4@nixpkgs.nixlore.dev>
References: <402874@nixpkgs.nixlore.dev> <402874.patch.a48faa434fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402874#discussion_r2067122383
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
> @@ -53,9 +54,9 @@ stdenv.mkDerivation {
> [...]
>    # libstdc++.so.6 for @parcel/watcher
>    postFixup = ''
> -    wrapProgram $out/bin/tailwindcss --prefix LD_LIBRARY_PATH : ${
> -      lib.makeLibraryPath [ stdenv.cc.cc.lib ]
> -    }
> +    wrapProgram $out/bin/tailwindcss \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc.lib ]} \
> +      --prefix PATH : ${watchman}/bin

```suggestion
      --prefix PATH : ${lib.makeBinPath [ watchman ]}
```

Not a blocking suggestion, but could be nice to leverage the helper here too.
