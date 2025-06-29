From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Sun, 29 Jun 2025 20:11:09 +0000
Message-ID: <398727.rc2173899508@nixpkgs.nixlore.dev>
In-Reply-To: <398727.patch.e53d3167d9b0@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.patch.e53d3167d9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2173899508
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libcxx/default.nix b/pkgs/os-specific/darwin/libcxx/default.nix
> @@ -0,0 +1,26 @@
> +{
> +  apple-sdk,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "libcxx";
> +  inherit (apple-sdk) src version;

I’m a bit worried that macOS SDK versions look enough like LLVM versions that people might be smart and try to condition on `libc++` version and fail. But I’m not sure if we can do anything better, either…
