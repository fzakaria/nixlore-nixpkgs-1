From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:52:02 +0000
Message-ID: <402019.rc2197796190@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.c24455d0b43d@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.c24455d0b43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197796190
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcap/package.nix b/pkgs/by-name/mc/mcap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "foxglove";
> +    repo = "mcap";
> +    rev = "releases/mcap-cli/v${finalAttrs.version}";
> +    hash = "sha256-1NJ50dgbizOSl0ZMoqmuQxHc7Ca5JgS1bJ7tREDaKIU=";
> +    fetchSubmodules = true;
> +  };
> +
> +  sourceRoot = "source/cpp";

Shouldn't this be

```suggestion
  sourceRoot = "${finalAttrs.src.name}/source/cpp";
```

Very well could be wrong, but I think this is more robust. `sourceRoot` is weird and I still don't understand it particularly well.
