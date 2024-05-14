From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tickr: init at 0.7.1
Date: Tue, 14 May 2024 09:05:48 +0000
Message-ID: <311602.rc1599662566@nixpkgs.nixlore.dev>
In-Reply-To: <311602.patch.5a2e0c314b6f@nixpkgs.nixlore.dev>
References: <311602@nixpkgs.nixlore.dev> <311602.patch.5a2e0c314b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311602#discussion_r1599662566
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tickr/package.nix b/pkgs/by-name/ti/tickr/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    substituteInPlace src/tickr/tickr.h \
> +        --replace-fail "/usr/share" "$out/share"
> +
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace src/tickr/tickr.h \
        --replace-fail "/usr/share" "$out/share"
  '';
```
