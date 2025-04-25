From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud-desktop: init at 1.0.0
Date: Fri, 25 Apr 2025 21:29:05 +0000
Message-ID: <401584.rc2060902385@nixpkgs.nixlore.dev>
In-Reply-To: <401584.patch.cfc0080deeeb@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev> <401584.patch.cfc0080deeeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584#discussion_r2060902385
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "opencloud-desktop";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "opencloud-eu";
> +    repo = "desktop";
> +    tag = "v${version}";

finalAttrs is preferred
```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "opencloud-desktop";
  version = "1.0.0";
  src = fetchFromGitHub {
    owner = "opencloud-eu";
    repo = "desktop";
    tag = "v${finalAttrs.version}";
```
