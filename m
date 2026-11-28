From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Sat, 28 Nov 2026 02:48:02 +0000
Message-ID: <582335.rc4725122955@nixpkgs.nixlore.dev>
In-Reply-To: <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev> <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#discussion_r4725122955
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128024802.lxYdZ9SwSOgEiBs8kIAU6CJiBb0RzPtXWF67cdPZ6xQ@z>

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -229,6 +253,13 @@ stdenv.mkDerivation (
> [...]
> +    }
> +    // lib.optionalAttrs withBrowser {
> +      inherit browser;
> +      tests.browser = callPackage ./browser-test.nix {
> +        inherit browser;
> +        t3code = finalAttrs.finalPackage;
> +      };
>      };

Move `passthru.browser` and `passthru.tests.browser` to `package.nix` so the VM test exercises the wrapped `t3code` package.

```suggestion
    };
```
