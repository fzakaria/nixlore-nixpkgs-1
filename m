From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-gate: init at 0.11.3
Date: Thu, 14 Dec 2023 20:16:17 +0000
Message-ID: <273562.rc1427227380@nixpkgs.nixlore.dev>
In-Reply-To: <273562.patch.df7672c36c8e@nixpkgs.nixlore.dev>
References: <273562@nixpkgs.nixlore.dev> <273562.patch.df7672c36c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273562#discussion_r1427227380
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-gate/package.nix b/pkgs/by-name/aw/aws-gate/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rev = version;
> +    hash = "sha256-9w2jP4s1HXf1gYiXX05Dt2iXt0bR0U48yc8h9T5M+EQ=";
> +  };
> +
> +  patches = [
> +    ./disable-bootstrap.patch
> +  ];
> +

As mentioned in the above comment, the `postPatch` hook could look like this:

```suggestion

  postPatch = ''
    rm aws_gate/bootstrap.py tests/unit/test_bootstrap.py
  '';

```
