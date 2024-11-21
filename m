From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Thu, 21 Nov 2024 17:22:51 +0000
Message-ID: <357946.rc1852566541@nixpkgs.nixlore.dev>
In-Reply-To: <357946.r2452167223@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.r2452167223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1852566541
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phase/default.nix b/pkgs/development/tools/phase/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    };
> +    "aarch64-darwin" = {
> +      archivePath = "Darwin-binary-arm64";
> +      archString = "macos_arm64";
> +    };
> +  };
> +
> +  system = stdenv.hostPlatform.system;

```suggestion
  inherit (stdenv.hostPlatform) system;
```
