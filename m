From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-voc: init at 1.1.0
Date: Thu, 08 Jan 2026 10:10:57 +0000
Message-ID: <376541.rc2671736782@nixpkgs.nixlore.dev>
In-Reply-To: <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
References: <376541@nixpkgs.nixlore.dev> <376541.patch.fb6965872648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376541#discussion_r2671736782
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "JUCE_COPY_PLUGIN_AFTER_BUILD" false)
> +    "--preset ninja-gcc"
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
`patchPhase` should never be overriden, otherwise the `patches` list will not work as intended.
