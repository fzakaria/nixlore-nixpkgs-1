From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-copilot: init at 0.5.4-beta
Date: Tue, 19 Mar 2024 12:42:24 +0000
Message-ID: <297073.rc1530287968@nixpkgs.nixlore.dev>
In-Reply-To: <297073.patch.96157bbc2fe7@nixpkgs.nixlore.dev>
References: <297073@nixpkgs.nixlore.dev> <297073.patch.96157bbc2fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297073#discussion_r1530287968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-copilot/package.nix b/pkgs/by-name/gh/gh-copilot/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gh-copilot";
> +  version = "0.5.4-beta";
> +
> +  src = fetchurl {
> +    name = "gh-copilot";
> +    url = "https://github.com/github/gh-copilot/releases/download/v${version}/${systemToBinary.${system}.name}";
> +    sha256 = systemToBinary.${system}.hash;

```suggestion
    hash = systemToBinary.${system}.hash;
```
