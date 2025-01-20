From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Mon, 20 Jan 2025 23:29:16 +0000
Message-ID: <366043.rc1922909520@nixpkgs.nixlore.dev>
In-Reply-To: <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1922909520
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  buildInputs =
> +    [ openssl ]
> +    ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
> +      glib-networking
> +      webkitgtk_4_1
> +    ];
> +
> +  doCheck = false; # This version's tests do not pass

There's a tauri bug that causes black screen for some users, see https://github.com/tauri-apps/tauri/issues/9304

![Untitled](https://github.com/user-attachments/assets/d41f5aab-68c2-41cb-9e8c-189edbaebcfc)

This fixes the issue

```suggestion
  preFixup = ''
    gappsWrapperArgs+=(
      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1
    )
  '';
	
  doCheck = false; # This version's tests do not pass
```
