From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenv: init 1.2.0
Date: Fri, 22 Mar 2024 12:10:59 +0000
Message-ID: <297642.rc1535478208@nixpkgs.nixlore.dev>
In-Reply-To: <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
References: <297642@nixpkgs.nixlore.dev> <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297642#discussion_r1535478208
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --bash <($out/bin/tenv completion bash) \
> +      --fish <($out/bin/tenv completion fish)
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = tenv;
> +    command = "HOME=$TMPDIR tenv --version";
> +  };

```suggestion
  passthru.tests.version = testers.testVersion {
    command = "HOME=$TMPDIR tenv --version";
    package = tenv;
    version = "v${version}";
  };
```
Please:
- test tests before pushing them.
  It's good practice to add an invalid value to check if it fails (it should).
- to check test, run:
  > nix build .#tenv.passthru.tests.version
