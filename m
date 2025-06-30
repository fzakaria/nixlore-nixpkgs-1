From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dam: init at 0-unstable-2025-04-20
Date: Mon, 30 Jun 2025 18:58:48 +0000
Message-ID: <421263.rc2175702730@nixpkgs.nixlore.dev>
In-Reply-To: <421263.patch.d4f30bd00bb3@nixpkgs.nixlore.dev>
References: <421263@nixpkgs.nixlore.dev> <421263.patch.d4f30bd00bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421263#discussion_r2175702730
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dam/package.nix b/pkgs/by-name/da/dam/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "dam";
> +  version = "0-unstable-2025-04-20";
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/sewn/dam.git";
> +    hash = "sha256-+DozBpc3vMQ/Wmp5WuYuL00lWCFQLUGMGPwtWiBZdqc=";
> +    fetchSubmodules = true;
> +  };

`fetchFromGitea` exists
```suggestion
  src = fetchFromGitea {
    domain = "codeberg.org"
    owner = "sewn"
    repo = "dam";
    hash = "";
    fetchSubmodules = true;
  };
```
(might need to regenerate the hash)
