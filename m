From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Sat, 25 Jan 2025 12:33:13 +0000
Message-ID: <376490.rc1929535190@nixpkgs.nixlore.dev>
In-Reply-To: <376490.patch.16cdde80082e@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev> <376490.patch.16cdde80082e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#discussion_r1929535190
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -431,6 +437,14 @@ in
>          default = true;
>        };
>  
> +      extraJsonFile = mkOption {
> +        description = "File with JSON data for provisioning persons, groups & systems. Nix options take
> +          precedence over the contents of this file. The accepted JSON schema can be found at

Why do the Nix definitions take precedence over `extraJsonFile`? Not to say this is wrong, but I'm curious why you chose this order. Thinking of all the `extra*` options in other nix modules, I may intuitively have expected the `extraJsonFile` to take precedence.
