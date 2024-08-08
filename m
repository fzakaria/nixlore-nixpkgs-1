From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic-unwrapped, tectonic: fix build
Date: Thu, 08 Aug 2024 09:03:27 +0000
Message-ID: <333143.rc1709008881@nixpkgs.nixlore.dev>
In-Reply-To: <333143.patch.b12a306304bc@nixpkgs.nixlore.dev>
References: <333143@nixpkgs.nixlore.dev> <333143.patch.b12a306304bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333143#discussion_r1709008881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
> @@ -16,20 +16,37 @@
> [...]
> -    rev = "tectonic@${version}";
> -    sha256 = "sha256-xZHYiaQ8ASUwu0ieHIXcjRaH06SQoB6OR1y7Ok+FjAs=";
> +  /**
> +    `src` is patched up front before Cargo vendoring. We cannot reply on `patchPhase`
> +    since Cargo vendoring happens before `patchPhase`. This is documented in:
> +
> +    https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md
> +  */

Did you try cargoPatches?


```suggestion
  # src is patched up front before Cargo vendoring because patchPhase happens after it
```

PS: that link is super generic and you can't find anything in it. At least link a headline inside of it but IMO linking this here is unecessary.
