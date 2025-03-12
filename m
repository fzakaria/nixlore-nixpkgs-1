From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minbrowser: init at 1.34.1
Date: Wed, 12 Mar 2025 16:00:25 +0000
Message-ID: <387603.rc1991820702@nixpkgs.nixlore.dev>
In-Reply-To: <387603.patch.5c0cea5fb261@nixpkgs.nixlore.dev>
References: <387603@nixpkgs.nixlore.dev> <387603.patch.5c0cea5fb261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387603#discussion_r1991820702
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minbrowser/package.nix b/pkgs/by-name/mi/minbrowser/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      libXext # libXext.so
> +      libXfixes # libXfixes.so
> +      libXrandr # libXrandr.so
> +    ])
> +    nss # libnss3.so
> +    alsa-lib # libasound.so
> +    glib # libglib-2.0.so libgobject-2.0.so libgio.so
> +    stdenv.cc.cc.lib # libgcc_s.so

```suggestion
    (lib.getLib stdenv.cc.cc) # libgcc_s.so
```
#354197
