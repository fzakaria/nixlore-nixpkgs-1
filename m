From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Thu, 27 Feb 2025 14:45:05 +0000
Message-ID: <379095.rc1973724521@nixpkgs.nixlore.dev>
In-Reply-To: <379095.patch.930539872994@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev> <379095.patch.930539872994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#discussion_r1973724521
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +      runHook preBuild
> +      read -ra openssl_args < <(pkg-config --libs openssl)
> +      read -ra libpulse_args < <(pkg-config --cflags --libs libpulse)
> +      # Comment out `-D WRAP_FORCE_SINK_HARDWARE` to disable the patch that forces wemeet detects sink as hardware sink
> +      $CC $CFLAGS -Wall -Wextra -fPIC -shared \
> +        "''${openssl_args[@]}" "''${libpulse_args[@]}" \
> +        -o libwemeetwrap.so wrap.c -D WRAP_FORCE_SINK_HARDWARE
> +      runHook postBuild

```suggestion
        -o libwemeetwrap.so wrap.c -D WRAP_FORCE_SINK_HARDWARE
        
      runHook postBuild
```
