From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitget: init at 0.0.2
Date: Sun, 13 Apr 2025 17:20:18 +0000
Message-ID: <398168.rc2041169273@nixpkgs.nixlore.dev>
In-Reply-To: <398168.patch.65405354df65@nixpkgs.nixlore.dev>
References: <398168@nixpkgs.nixlore.dev> <398168.patch.65405354df65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398168#discussion_r2041169273
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitget/package.nix b/pkgs/by-name/ki/kitget/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "kiget";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "adamperkowski";
> +    repo = "kitget";
> +    tag = "v${version}";

finalAttrs is generally preferred to rec
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "kiget";
  version = "0.0.1";

  src = fetchFromGitHub {
    owner = "adamperkowski";
    repo = "kitget";
    tag = "v${finalAttrs.version}";
```
