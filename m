From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.wl-clipboard: init at 0-unstable-2025-05-22
Date: Fri, 23 May 2025 18:54:12 +0000
Message-ID: <410211.rc2105244348@nixpkgs.nixlore.dev>
In-Reply-To: <410211.patch.220971dbaa93@nixpkgs.nixlore.dev>
References: <410211@nixpkgs.nixlore.dev> <410211.patch.220971dbaa93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410211#discussion_r2105244348
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Wayland implementation of a simple system clipboard for yazi file manager";
> +    homepage = "https://github.com/grappas/wl-clipboard.yazi";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ felipe-9 ];
> +  };

```suggestion
  meta = {
    description = "Wayland implementation of a simple system clipboard for yazi file manager";
    homepage = "https://github.com/grappas/wl-clipboard.yazi";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ felipe-9 ];
  };
```
Avoid using `with lib`, it's a large namespace and bringing it to the scope increases eval time
