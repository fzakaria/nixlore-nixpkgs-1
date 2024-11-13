From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.4.3.6442 -> 0.5.1.7247
Date: Wed, 13 Nov 2024 16:40:17 +0000
Message-ID: <353255.rc1840784307@nixpkgs.nixlore.dev>
In-Reply-To: <353255.patch.b1fa370d51ae@nixpkgs.nixlore.dev>
References: <353255@nixpkgs.nixlore.dev> <353255.patch.b1fa370d51ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353255#discussion_r1840784307
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1606,12 +1606,15 @@ with pkgs;
> [...]
> -    catch2 = catch2_3;
> -    fmt = fmt_9;
> +  alacritty = callPackage ../applications/terminal-emulators/alacritty {
> +    inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
> +  };
> +
> +  blackbox-terminal = callPackage ../applications/terminal-emulators/blackbox-terminal { };
> +

```suggestion
```

This is likely the cause of the eval errors
