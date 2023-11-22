From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Wed, 22 Nov 2023 12:34:29 +0000
Message-ID: <265964.rc1401980143@nixpkgs.nixlore.dev>
In-Reply-To: <265964.rc1401630233@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev> <265964.rc1401630233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#discussion_r1401980143
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -148,6 +153,32 @@ let
> [...]
> +    path:
> +    if ! isPath path then
> +      if isStringLike path then
> +        throw ''
> +          lib.fileset.maybeMissing: Argument ("${toString path}") is a string-like value, but it should be a path instead, see https://nixos.org/manual/nix/stable/language/values#type-path.''
> +      else
> +        throw ''
> +          lib.fileset.maybeMissing: Argument is of type ${typeOf path}, but it should be a path instead, see https://nixos.org/manual/nix/stable/language/values#type-path.''

Fair enough, removed them again!
