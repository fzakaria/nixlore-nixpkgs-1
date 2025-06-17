From: "jessie-ross" <jessie-ross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] command-not-found: disable by default, simplify, document
Date: Tue, 17 Jun 2025 04:12:10 +0000
Message-ID: <416425.rc2151279327@nixpkgs.nixlore.dev>
In-Reply-To: <416425.rc2150137519@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev> <416425.rc2150137519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425#discussion_r2151279327
X-GitHub-Login: jessie-ross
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

Good point, I've added more context in.
