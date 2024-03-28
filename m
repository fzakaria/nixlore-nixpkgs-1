From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Thu, 28 Mar 2024 22:38:28 +0000
Message-ID: <299797.rc1543801854@nixpkgs.nixlore.dev>
In-Reply-To: <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev> <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#discussion_r1543801854
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstep/package.nix b/pkgs/by-name/ds/dstep/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    description =
> +      "A tool for converting C and Objective-C headers to D modules";
> +    homepage = "https://github.com/jacob-carlborg/dstep";
> +    license = licenses.boost;
> +    mainProgram = "dstep";
> +    maintainers = with maintainers; [ imrying ];
> +    platforms = builtins.attrNames sources;
> +  };

Since you are picking this from precompiled packages, set `sourceProvenance`:

```suggestion
    sourceProvenance = with lib.sourceTypes;  [ binaryNativeCode ];
  };
```
