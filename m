From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Mon, 20 Nov 2023 00:06:17 +0000
Message-ID: <265964.rc1398524947@nixpkgs.nixlore.dev>
In-Reply-To: <265964.patch.1cc2c2f13d7a@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev> <265964.patch.1cc2c2f13d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#discussion_r1398524947
X-GitHub-Login: roberth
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

Same here.
Might be helpful to have a function that generates an explanation or something. Or just a let binding with the url?
