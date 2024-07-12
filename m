From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Fri, 12 Jul 2024 16:52:10 +0000
Message-ID: <301634.rc1676197809@nixpkgs.nixlore.dev>
In-Reply-To: <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev> <301634.patch.0671103759a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#discussion_r1676197809
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -96,6 +96,68 @@ let
> [...]
> +          addFlagTo string hello
> +          addFlagTo string bar
> +          addFlagTo string "baz"
> +          # Add the same flags again, to test that they don't get added twice
> +          addFlagTo string foo
> +          addFlagTo string hello
> +          # Add a flag with quotes and containing some other flags as a substring
> +          addFlagTo string --say=\"hello world\"

Did you mean to be providing three arguments to `addFlagTo` here, two of which contain unmatched quote characters?
