From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feluda: init at 1.3.0
Date: Fri, 14 Feb 2025 22:38:30 +0000
Message-ID: <382154.rc1956791370@nixpkgs.nixlore.dev>
In-Reply-To: <382154.patch.c9a51490b1db@nixpkgs.nixlore.dev>
References: <382154@nixpkgs.nixlore.dev> <382154.patch.c9a51490b1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382154#discussion_r1956791370
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feluda/package.nix b/pkgs/by-name/fe/feluda/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "feluda";
> +  version = "2.7.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "anistark";
> +    repo = pname;
> +    rev = "98fd4a640cec620dee85c595ec1376949bb025e5";

please use the version tag. `https://github.com/anistark/feluda/releases/tag/1.3.0`. the version should be 1.3.0 as well. Also, please do not use pname recursively. Also, please use hash with the hash prefix instead of sha256. Example:
```suggestion
    repo = "feluda";
    tag = version;
    hash = "sha256-...";
```
