From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uvwasi: init at 0.0.21
Date: Thu, 29 May 2025 08:58:04 +0000
Message-ID: <406004.rc2113526087@nixpkgs.nixlore.dev>
In-Reply-To: <406004.patch.808d7c9a2f1e@nixpkgs.nixlore.dev>
References: <406004@nixpkgs.nixlore.dev> <406004.patch.808d7c9a2f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406004#discussion_r2113526087
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvwasi/package.nix b/pkgs/by-name/uv/uvwasi/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-po2Pwqf97JXGKY8WysvyR1vSkqQ4XIF0VQG+83yV9nM=";
> +  };
> +
> +  # Patch was sent upstream: https://github.com/nodejs/uvwasi/pull/302.
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}/uvwasi' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}'

```suggestion
      --replace-fail 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}/uvwasi' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}'
```
`--replace` was replaced by `--replace-{warn,fail,quiet}`, which explicitly state what happens if the replacement does not match (print warning / fail build / ignore quietly).
