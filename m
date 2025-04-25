From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzf-rs: init at 1.0.0
Date: Fri, 25 Apr 2025 21:24:46 +0000
Message-ID: <401638.rc2060899152@nixpkgs.nixlore.dev>
In-Reply-To: <401638.patch.6071c86c0081@nixpkgs.nixlore.dev>
References: <401638@nixpkgs.nixlore.dev> <401638.patch.6071c86c0081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401638#discussion_r2060899152
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tz/tzf-rs/package.nix b/pkgs/by-name/tz/tzf-rs/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tzf-rs";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ringsaturn";
> +    repo = "tzf-rs";
> +    rev = "v${version}";

using finalAttrs would be better here
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "tzf-rs";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "ringsaturn";
    repo = "tzf-rs";
    rev = "v${finalAttrs.version}";
```
