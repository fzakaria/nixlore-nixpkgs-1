From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 07 Apr 2024 13:28:51 +0000
Message-ID: <288841.rc1554976243@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1553821099@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1553821099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1554976243
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19100,6 +19100,9 @@ with pkgs;
>  
>    inotify-tools = callPackage ../development/tools/misc/inotify-tools { };
>  
> +  inherit (callPackages ../applications/misc/inochi2d { })

I have 1 other method, which could work, used by e.g the `ed` package:
`callPackage` doesn't require a file as an input, it can take in a function directly, so we can first do `import` then `callPackage`.

So we could have `generic.nix` take be a nested function, the outer function takes in the per-package args, the inner function args get populated by `callPackage`

```nix
{
  inochi-session = callPackage (import ./generic.nix {
    pname = "inochi-session";
    ...
  });
}
```

Though, I believe the current implementation is more understandable.
