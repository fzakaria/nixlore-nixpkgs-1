From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Tue, 25 Jun 2024 13:56:07 +0000
Message-ID: <315025.rc1652872386@nixpkgs.nixlore.dev>
In-Reply-To: <315025.patch.d1dee481a509@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev> <315025.patch.d1dee481a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#discussion_r1652872386
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dssat/package.nix b/pkgs/by-name/ds/dssat/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  # maintainers are on windows and have CRLF endings in their files
> +  # And github returns a patch file in unix format only.
> +  patchPhase = ''
> +    runHook prePatchPhase
> +    cp ${charLimitPatch} ./limit-path.patch
> +    ${lib.getExe' dos2unix "unix2dos"} ./limit-path.patch
> +    patch --binary -p1 < ./limit-path.patch
> +    runHook postPatchPhase

```suggestion
    runHook postPatch
```
