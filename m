From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.2.3 -> 1.3.0
Date: Mon, 26 Aug 2024 06:37:40 +0000
Message-ID: <337324.rc1730753847@nixpkgs.nixlore.dev>
In-Reply-To: <337324.rc1730589766@nixpkgs.nixlore.dev>
References: <337324@nixpkgs.nixlore.dev> <337324.rc1730589766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337324#discussion_r1730753847
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -33,50 +33,61 @@
> [...]
> -  '';
> +  patches = [
> +    # Currently, cargo.lock is broken, so we need to update it using a patch
> +    (fetchpatch {
> +      url = "https://github.com/rustdesk/rustdesk/pull/9171/commits/6a2bc35e542cdde5944501e1ef88b4005e7b3991.patch";
> +      hash = "sha256-/MGHuk7icB8frSbyKsZsjBYXp+IyngdHR5pZu3SGSO8=";
> +    })
> +  ];

Ok yes this is way better with a ln.
without it, I get this error : 
```bash
building '/nix/store/yh8s0widi99xihyf7igz27rwch2pq9vn-cargo-vendor-dir.drv'...
ln: failed to create symbolic link '/nix/store/8hapv8ax8i7631is0wfsrhq93vkcsxbj-cargo-vendor-dir/core-foundation-sys-0.8.6/8ryg75d8l1wwd7aw5s4zy4qywgvkw0l3-core-foundation-sys-0.8.6': Permission denied
error: builder for '/nix/store/yh8s0widi99xihyf7igz27rwch2pq9vn-cargo-vendor-dir.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/8hapv8ax8i7631is0wfsrhq93vkcsxbj-cargo-vendor-dir/core-foundation-sys-0.8.6/8ryg75d8l1wwd7aw5s4zy4qywgvkw0l3-core-foundation-sys-0.8.6': Permission denied
       For full logs, run 'nix log /nix/store/yh8s0widi99xihyf7igz27rwch2pq9vn-cargo-vendor-dir.drv'.
error: 1 dependencies of derivation '/nix/store/9fw71vs9gvdjwd771ir2nnly8ddybdj0-rustdesk-1.3.0.drv' failed to build
```
