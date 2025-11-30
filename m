From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 30 Nov 2025 17:08:42 +0000
Message-ID: <423945.rc2574236185@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2574236185
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  # Signed source tarball
> +  src = fetchurl {
> +    url =
> +      with finalAttrs;
> +      "https://github.com/regina-normal/regina/releases/download/regina-${version}/regina-${version}.tar.gz";
> +    hash = "sha256-dBMQFAmbdwg90dCQBP1ryXJCHHktGIzfQ/D9Ecpssu0=";
> +  };

it's the same source as in the repo, just use `fetchFromGithub` instead
```suggestion
  src = fetchFromGitHub {
    owner = "regina-normal";
    repo = "regina";
    tag = "regina-${finalAttrs.version}";
    hash = ""; # populate yourself
  };
```
