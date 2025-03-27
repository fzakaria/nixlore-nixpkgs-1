From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretls: init at 3.8.1
Date: Thu, 27 Mar 2025 18:45:52 +0000
Message-ID: <393761.rc2017433996@nixpkgs.nixlore.dev>
In-Reply-To: <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev> <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761#discussion_r2017433996
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretls/package.nix b/pkgs/by-name/li/libretls/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "libretls";
> +  version = version;
> +
> +  src = fetchgit {
> +    url = "https://git.causal.agency/libretls";
> +    tag = version;

You could make use of the [`finalAttrs` pattern](https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes) here:

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "libretls";
  version = "3.8.1";

  src = fetchgit {
    url = "https://git.causal.agency/libretls";
    tag = finalAttrs.version;
```
