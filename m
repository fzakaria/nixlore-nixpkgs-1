From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.5.4 -> 4.9.1
Date: Fri, 08 Dec 2023 01:12:57 +0000
Message-ID: <272774.rc1419817215@nixpkgs.nixlore.dev>
In-Reply-To: <272774.patch.d31e17fa566a@nixpkgs.nixlore.dev>
References: <272774@nixpkgs.nixlore.dev> <272774.patch.d31e17fa566a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272774#discussion_r1419817215
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
> @@ -2,20 +2,25 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  src =
> +    if builtins.elem stdenv.hostPlatform.system lib.platforms.linux
> +    then passthru.sources.linux
> +    else passthru.sources.darwin;

```suggestion
  src =
    passthru.sources.${stdenv.hostPlatform.system}
    or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
