From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init at 1.1.5
Date: Tue, 21 May 2024 08:16:31 +0000
Message-ID: <312961.rc1607858711@nixpkgs.nixlore.dev>
In-Reply-To: <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
References: <312961@nixpkgs.nixlore.dev> <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312961#discussion_r1607858711
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  meta = with lib; {
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "Tencent QQ Music";
> +    homepage = "https://y.qq.com/";
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.unfree;
> +  };

`sourceProvenance` is required for packages that are sourced from a .deb file like this
```suggestion
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```
