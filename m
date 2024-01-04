From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Thu, 04 Jan 2024 13:21:52 +0000
Message-ID: <267189.rc1441742347@nixpkgs.nixlore.dev>
In-Reply-To: <267189.rc1391940963@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev> <267189.rc1391940963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#discussion_r1441742347
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ansi.nix b/lib/ansi.nix
> @@ -0,0 +1,42 @@
> [...]
> +    magenta = 5;
> +    cyan = 6;
> +    white = 7;
> +  };
> +  color = {
> +    fg = builtins.mapAttrs (name: value: "${esc}[3${toString value}m") colorCode;
> +    bg = builtins.mapAttrs (name: value: "${esc}[4${toString value}m") colorCode;
> +  };

Update: As written by @infinisil in https://github.com/NixOS/nixpkgs/pull/267189#issuecomment-1854687046

Functionality is/should be primarily for Nix, not for shell scripts.
