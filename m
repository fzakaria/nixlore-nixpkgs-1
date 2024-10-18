From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microsoft-edge: Mirror google-chrome derivation
Date: Fri, 18 Oct 2024 18:53:44 +0000
Message-ID: <347836.rc1806902379@nixpkgs.nixlore.dev>
In-Reply-To: <347836.patch.a0dfcc7f1167@nixpkgs.nixlore.dev>
References: <347836@nixpkgs.nixlore.dev> <347836.patch.a0dfcc7f1167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347836#discussion_r1806902379
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -0,0 +1,289 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  inherit pname;
> +  version = "129.0.2792.65";
> +
> +  src = fetchurl {
> +    url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${version}-1_amd64.deb";

```suggestion
    url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
```
