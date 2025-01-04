From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More string fixes
Date: Sat, 04 Jan 2025 23:48:00 +0000
Message-ID: <367757.rc1903169937@nixpkgs.nixlore.dev>
In-Reply-To: <367757.patch.603733851b49@nixpkgs.nixlore.dev>
References: <367757@nixpkgs.nixlore.dev> <367757.patch.603733851b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367757#discussion_r1903169937
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -93,7 +93,7 @@ let
>    # The idea is to match everything that looks like `$term =`
>    # but not `# $term something something`
>    # or `# $term = some value` because those are comments.
> -  configContainsSetting = lines: term: (match "^[^#]*\b${term}\b.*=" lines) != null;
> +  configContainsSetting = lines: term: (match "^[^#]*${term}[[:blank:]]*=.*" lines) != null;

@piegamesde:
> @2xsaiko Nix does not know about `\b` (or any other escape sequence), what's the intent of the regex here?

I didn't write that, but I think this now almost does what is intended. It matches "xfoo =" for term="foo" though. I would write

```suggestion
  configContainsSetting = lines: term: (match "[[:blank:]]*${term}[[:blank:]]*=.*" lines) != null;
```

@RaitoBezarius what do you think? Looks like you wrote this originally.

Good to know it doesn't support these escapes.
