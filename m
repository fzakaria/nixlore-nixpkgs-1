From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Mon, 20 Nov 2023 16:57:50 +0000
Message-ID: <265964.rc1399495214@nixpkgs.nixlore.dev>
In-Reply-To: <265964.rc1398524947@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev> <265964.rc1398524947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#discussion_r1399495214
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -709,4 +710,31 @@ in {
> [...]
> +    path:
> +    if ! isPath path then
> +      if isStringLike path then
> +        throw ''
> +          lib.fileset.maybeMissing: Argument ("${toString path}") is a string-like value, but it should be a path instead.''
> +      else
> +        throw ''
> +          lib.fileset.maybeMissing: Argument is of type ${typeOf path}, but it should be a path instead.''

Just for the sake of consistency I'd prefer just copying it to all the error messages for now. We could consider having a dedicated `lib/fileset/errors.nix` in the future to collect and abstract over all error messages together.
