From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termsnap: init at 0.3.0
Date: Fri, 19 Jul 2024 20:02:06 +0000
Message-ID: <327997.rc1684924775@nixpkgs.nixlore.dev>
In-Reply-To: <327997.patch.61c406bef524@nixpkgs.nixlore.dev>
References: <327997@nixpkgs.nixlore.dev> <327997.patch.61c406bef524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327997#discussion_r1684924775
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termsnap/package.nix b/pkgs/by-name/te/termsnap/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "termsnap";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tomcur";
> +    repo = pname;
> +    rev = "${pname}-v${version}";

Superfluous use of `pname` is frowned upon (for details see #277994):
```suggestion
    repo = "termsnap";
    rev = "termsnap-v${version}";
```
