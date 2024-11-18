From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-next-{desktop,server}: init at 0.90.12
Date: Mon, 18 Nov 2024 19:31:07 +0000
Message-ID: <356930.rc1847139831@nixpkgs.nixlore.dev>
In-Reply-To: <356930@nixpkgs.nixlore.dev>
References: <356930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356930#discussion_r1847139831
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trilium-next/server.nix b/pkgs/by-name/tr/trilium-next/server.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/trilium-server
> +
> +    cp -r ./* $out/share/trilium-server
> +
> +    makeWrapper $out/share/trilium-server/node/bin/node $out/bin/trilium-server \
> +      --chdir "$out/share/trilium-server" \
> +      --add-flags "src/www"

Causes the setup page to be blank. See https://github.com/TriliumNext/Notes/issues/483
Can be fixed by:

```diff
-      --add-flags "src/www"
+      --add-flags "src/main"
```
