From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Wed, 08 Jan 2025 13:54:14 +0000
Message-ID: <371943.rc1907221330@nixpkgs.nixlore.dev>
In-Reply-To: <371943.patch.c344ec670a3e@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev> <371943.patch.c344ec670a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#discussion_r1907221330
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "freerouting";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "freerouting";
> +    repo = "freerouting";
> +    tag = "v${version}";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "freerouting";
  version = "2.0.1";

  src = fetchFromGitHub {
    owner = "freerouting";
    repo = "freerouting";
    tag = "v${finalAttrs.version}";
```
Is there a reason I missed for not using the `finalAttrs` pattern here ?
