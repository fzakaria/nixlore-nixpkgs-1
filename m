From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: drop perl bindings
Date: Wed, 04 Dec 2024 08:52:34 +0000
Message-ID: <361700.rc1868990637@nixpkgs.nixlore.dev>
In-Reply-To: <361700.patch.e6146272ea97@nixpkgs.nixlore.dev>
References: <361700@nixpkgs.nixlore.dev> <361700.patch.e6146272ea97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361700#discussion_r1868990637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/copy-tarballs.pl b/maintainers/scripts/copy-tarballs.pl
> @@ -20,14 +20,46 @@
> [...]
>  
>  sub usage {
>      die "Syntax: $0 [--dry-run] [--exclude REGEXP] [--expr EXPR | --file FILES...]\n";
>  }
>  
> +sub isValidPath {
> +    my ($path) = @_;
> +    my $isValid = system("nix-store", "--verify-path", $path) == 0;

The original call did not check the contents, and that seems to be ok.
I don't think we have an exact command line equivalent except `nix path-info`, but that's experimental.

```suggestion
    my $isValid = system("nix-store", "--size", $path) == 0;
```
