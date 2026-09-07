From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Mon, 07 Sep 2026 01:17:47 +0000
Message-ID: <560397.rc3945906705@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3945906705
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260907011747.WE1k1g6PXdA8QTCS1OGlSfXEpinGhkiZM69YIVz68T8@z>

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -1,43 +1,140 @@
> [...]
> +  patches = [
> +    ./disable-download.patch
>    ];
>  
> -  dontUnpack = true;
> +  postPatch = ''
> +    substituteInPlace buildSrc/src/main/kotlin/Constants.kt \
> +      --replace-fail "getCommitCount()" "${lib.versions.patch finalAttrs.version}"

```suggestion
      --replace-fail "''${getCommitCount()}" "${lib.versions.patch finalAttrs.version}"
```
