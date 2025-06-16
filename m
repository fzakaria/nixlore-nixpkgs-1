From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] command-not-found: disable by default, simplify, document
Date: Mon, 16 Jun 2025 14:19:46 +0000
Message-ID: <416425.rc2150137519@nixpkgs.nixlore.dev>
In-Reply-To: <416425.patch.0e144f8f2723@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev> <416425.patch.0e144f8f2723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425#discussion_r2150137519
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
> @@ -10,6 +10,23 @@
>  
>  my $dbPath = "@dbPath@";
>  
> +if (! -e $dbPath) {
> +    print STDERR "$program: command not found\n";
> +    print STDERR "\n";
> +    print STDERR "command-not-found: Missing package database\n";

For a user that doesn't know about the `package-not-found` mechanism, this error lacks context.

```suggestion
    print STDERR "command-not-found:  A package providing $program can possibly be installed, but a package database is missing to tell for sure.\n";
```
... or the like would probably be more clear
