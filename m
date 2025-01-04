From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Module System error contexts for `imports` and module argument infinite recursions
Date: Sat, 04 Jan 2025 20:44:33 +0000
Message-ID: <370967.rc1903151085@nixpkgs.nixlore.dev>
In-Reply-To: <370967.patch.1d99ade87cb6@nixpkgs.nixlore.dev>
References: <370967@nixpkgs.nixlore.dev> <370967.patch.1d99ade87cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370967#discussion_r1903151085
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -404,7 +404,10 @@ let
>            };
>          in parentFile: parentKey: initialModules: args: collectResults (imap1 (n: x:
>            let
> -            module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
> +            module =
> +              builtins.addErrorContext
> +                "while loading imports of module `${parentFile}`"

Nix would compulsively start its own trace items with `while evaluating`, but does very little except reduce the signal to noise ratio. We can use a different verb that actually conveys information.

EDIT: fwiw I'm trying to improve the "compulsive" `while evaluating` too :)
