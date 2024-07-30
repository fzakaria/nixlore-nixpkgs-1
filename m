From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashdb: 5.0-1.1.2 -> 5.2-1.1.2
Date: Tue, 30 Jul 2024 14:27:13 +0000
Message-ID: <331015.rc1697069679@nixpkgs.nixlore.dev>
In-Reply-To: <331015.rc1697054331@nixpkgs.nixlore.dev>
References: <331015@nixpkgs.nixlore.dev> <331015.rc1697054331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331015#discussion_r1697069679
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -1,43 +1,50 @@
> [...]
>  
> +  buildInputs = [
> +    bashInteractive
> +    perl
> +    texi2html
> +  ];
> +
> +  # NOTE: disabled because of failing tests

Trying to figure out why the configure phase is only creating some of the integration tests... It picks up 13 of em and skips the rest so when the check runs it's missing the others and they all fail because the test file is missing.
