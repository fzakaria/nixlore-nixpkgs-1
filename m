From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Tue, 14 May 2024 08:32:00 +0000
Message-ID: <311299.rc1599606377@nixpkgs.nixlore.dev>
In-Reply-To: <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.patch.083f211783ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1599606377
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -425,4 +425,48 @@ in runBuildTests {
> [...]
> +      null = null;
> +      false = false;
> +      true = true;
> +      int = 10;
> +      float = 3.141;
> +      str = "foo";
> +      str_special = "foo\ntesthello'''";
> +      attrs.foo = null;

If adding `attrs.bar = "bar";` just under this line, will it convert it correctly into a single `attrs => [ 'bar' => 'bar', 'foo' => null ]` ?
