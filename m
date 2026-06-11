From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Thu, 11 Jun 2026 17:03:23 +0000
Message-ID: <521762.rc3397732459@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.0b7fdf3ef062@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.0b7fdf3ef062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3397732459
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260611170323.9KvBsygBlzTJyOxduTfXcmU2FwVzyqG5igQwPCrWsdI@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,285 @@
> [...]
> +        writableTmpDirAsHomeHook
> +      ]
> +      ++ lib.optionals stdenv.hostPlatform.isLinux [
> +        autoPatchelfHook
> +      ];
> +
> +      buildInputs = lib.optionals stdenv.hostPlatform.isLinux (
> +        map lib.getLib [

This shouldn't be necessary (btw, I find it surprising that there are no `buildInputs` for darwin)
```suggestion
        [
```
