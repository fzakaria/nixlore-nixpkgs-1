From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pydy: drop nose dependency
Date: Sun, 22 Sep 2024 21:37:51 +0000
Message-ID: <336241.rc1770640600@nixpkgs.nixlore.dev>
In-Reply-To: <336241.rc1729780085@nixpkgs.nixlore.dev>
References: <336241@nixpkgs.nixlore.dev> <336241.rc1729780085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336241#discussion_r1770640600
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydy/default.nix b/pkgs/development/python-modules/pydy/default.nix
> @@ -6,47 +6,53 @@
> [...]
>      inherit pname version;
>      hash = "sha256-aaRinJMGR8v/OVkeSp1hA4+QLOrmDWq50wvA6b/suvk=";
>    };
>  
> +  build-system = [ setuptools ];
> +
> +  patches = [
> +    # Migrate tests to pytest

@drupol, do you mind if I undraft this and merge? I don’t think we need to block on this as the patch will visibly fail on the next version bump, and it’s one of the few remaining uses of nose.
