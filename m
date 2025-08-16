From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpat: init at 1.3.0
Date: Sat, 16 Aug 2025 03:24:59 +0000
Message-ID: <384907.rc2280210129@nixpkgs.nixlore.dev>
In-Reply-To: <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
References: <384907@nixpkgs.nixlore.dev> <384907.patch.ba8ec9a36d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384907#discussion_r2280210129
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpat/package.nix b/pkgs/by-name/mc/mcpat/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    substituteInPlace mcpat.mk \
> +      --replace "CXX = g++ -m32" "CXX = g++" \
> +      --replace "CC  = gcc -m32" "CC  = gcc"
> +  ''
> +  + lib.optionalString (!stdenv.hostPlatform.isx86) ''
> +    substituteInPlace mcpat.mk \
> +      --replace "-msse2 -mfpmath=sse" ""
> +  '';

could you please use replace-fail instead

```suggestion
  postPatch = ''
    substituteInPlace mcpat.mk \
      --replace-fail "CXX = g++ -m32" "CXX = g++" \
      --replace-fail "CC  = gcc -m32" "CC  = gcc"
  ''
  + lib.optionalString (!stdenv.hostPlatform.isx86) ''
    substituteInPlace mcpat.mk \
      --replace-fail "-msse2 -mfpmath=sse" ""
  '';
```
