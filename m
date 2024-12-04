From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copy-tarballs: drop perl bindings
Date: Wed, 04 Dec 2024 09:16:02 +0000
Message-ID: <361700.rc1869034117@nixpkgs.nixlore.dev>
In-Reply-To: <361700.rc1868990637@nixpkgs.nixlore.dev>
References: <361700@nixpkgs.nixlore.dev> <361700.rc1868990637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361700#discussion_r1869034117
X-GitHub-Login: Mic92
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

We can actually always just call nix-store -r.
