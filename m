From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift-quit: init at 1.5
Date: Mon, 23 Sep 2024 10:15:55 +0000
Message-ID: <343928.rc1771123607@nixpkgs.nixlore.dev>
In-Reply-To: <343928.patch.a133f3bcb5d1@nixpkgs.nixlore.dev>
References: <343928@nixpkgs.nixlore.dev> <343928.patch.a133f3bcb5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343928#discussion_r1771123607
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swift-quit/package.nix b/pkgs/by-name/sw/swift-quit/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    description = "Automatic quitting of macOS apps when closing their windows.";
> +    homepage = "https://swiftquit.com/";
> +    license = licenses.gpl3;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ Enzime ];
> +    platforms = platforms.darwin;
> +  };

```suggestion
  meta = {
    description = "Automatic quitting of macOS apps when closing their windows.";
    homepage = "https://swiftquit.com/";
    license = lib.licenses.gpl3;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ Enzime ];
    platforms = lib.platforms.darwin;
  };
```

Would you remove `with lib;`? (ref: https://github.com/NixOS/nixpkgs/issues/208242)
