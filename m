From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 13:36:39 +0000
Message-ID: <264717.rc1378813036@nixpkgs.nixlore.dev>
In-Reply-To: <264717.patch.819198c11ff2@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev> <264717.patch.819198c11ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#discussion_r1378813036
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste-classic/package.nix b/pkgs/by-name/ce/celeste-classic/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  buildInputs = [ SDL2 ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dsm755 ${directory}/${srcbin} $out/bin/${outbin}
> +    install -Dm444 ${directory}/data.pod $out/bin/data.pod

This puts `data.pod` to `bin`, but it isn't a binary. Instead, do something like this:

```patch
-    install -Dsm755 ${directory}/${srcbin} $out/bin/${outbin}
-    install -Dm444 ${directory}/data.pod $out/bin/data.pod
+    install -Dsm755 ${directory}/${srcbin} $out/lib/${outbin}/${outbin}
+    install -Dm444 ${directory}/data.pod $out/lib/${outbin}/data.pod
+    mkdir -p $out/bin
+    ln -s $out/lib/${outbin}/${outbin} $out/bin/
```

If this doesn't work, use `makeWrapper` instead of `ln`.
