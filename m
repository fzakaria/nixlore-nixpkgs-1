From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] doas-keepenv: init at 1.0
Date: Tue, 06 May 2025 18:07:47 +0000
Message-ID: <404690.rc2076010102@nixpkgs.nixlore.dev>
In-Reply-To: <404690.patch.ee49807cea2a@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev> <404690.patch.ee49807cea2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690#discussion_r2076010102
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "doas-keepenv";
> +  version = "1.0-1";
> +
> +  src = fetchTarball {
> +    url = "https://github.com/stas-badzi/doas-keepenv/archive/refs/tags/1.0.tar.gz";
> +    sha256 = "sha256:15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "stas-badzi";
    repo = "doas-keepenv";
    tag = "1.0";
    sha256 = "15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
  };
```
