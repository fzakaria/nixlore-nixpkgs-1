From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 15:22:47 +0000
Message-ID: <349360.rc1807385488@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.1911b1e39902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807385488
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -0,0 +1,93 @@
> [...]
> +  cacert,
> +}:
> +
> +let
> +  replaceWorkspaceValues = writers.writePython3Bin "replace-workspace-values" {
> +    libraries = with python3Packages; [
> +      tomli
> +      tomli-w

python also can parse toml nativly now with https://docs.python.org/3/library/tomllib.html. It's only needed for writing, which doesn't seem to be used here?
