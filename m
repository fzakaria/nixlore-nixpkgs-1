From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Thu, 16 Jan 2025 12:49:01 +0000
Message-ID: <372249.rc1918450931@nixpkgs.nixlore.dev>
In-Reply-To: <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev> <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#discussion_r1918450931
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  dontWrapGApps = true;
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/readest \
> +      ''${gappsWrapperArgs[@]} \
> +      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1 \
> +      --prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}
    mv $out/share/applications/Readest.desktop $out/share/applications/readest.desktop
```

This should match the bin name or you need to set wmclass.
