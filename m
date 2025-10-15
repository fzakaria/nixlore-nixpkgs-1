From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Wed, 15 Oct 2025 03:13:14 +0000
Message-ID: <404233.rc2430995566@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2430995566
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -38,7 +38,10 @@ rec {
>  
>      :::
>    */
> -  toGNUCommandLineShell = options: attrs: lib.escapeShellArgs (toGNUCommandLine options attrs);
> +  toGNUCommandLineShell =
> +    builtins.warn

I think these should be `lib.warn`, [`builtins.warn` was added in `2.23`](https://nix.dev/manual/nix/2.24/release-notes/rl-2.23.html?highlight=builtins.warn) and we [still support `2.18`](https://github.com/NixOS/nixpkgs/blob/f92cc628b9e1981f8093e43f0f33a1dc67aa4f63/lib/minfeatures.nix#L9)
