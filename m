From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 09:39:56 +0000
Message-ID: <398813.rc2048605437@nixpkgs.nixlore.dev>
In-Reply-To: <398813@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2048605437
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  libxkbcommon,
> +  openssl,
> +  jemalloc,
> +  sqlite,
> +  vulkan-loader,
> +  wayland,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {

```suggestion
let
  binPath = lib.makeBinPath [
    iproute2
    iptables
  ];
in
rustPlatform.buildRustPackage (finalAttrs: {
```
