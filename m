From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Wed, 12 Jun 2024 07:08:39 +0000
Message-ID: <318525.rc1635928502@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1635928502
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge/package.nix b/pkgs/by-name/cl/clash-verge/package.nix
> @@ -1,66 +1,116 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> +      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
> +
> +    # correct path for resources
> +    substituteInPlace $cargoDepsCopy/tauri-utils-*/src/platform.rs \
> +       --replace-fail "\"/usr" "\"$out"

```suggestion
      --replace-fail "\"/usr" "\"$out"
```
