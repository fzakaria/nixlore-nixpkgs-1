From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Tue, 22 Apr 2025 06:25:53 +0000
Message-ID: <400369.rc2053410993@nixpkgs.nixlore.dev>
In-Reply-To: <400369.rc2051794552@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev> <400369.rc2051794552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369#discussion_r2053410993
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -283,35 +289,35 @@ For example:
> [...]
>  : The name of the resulting image.
>  
> -*`config`* (Attribute set)
> +_`config`_ (Attribute set)
>  
>  : Introduce the parameter. Maybe you have a test to make sure `{ }` is a sensible default; then you can say: these attributes are optional; `{ }` is a valid argument.
>  
> -  `outputHash` (String; _optional_)

Hm that seems to be a deficiency of any given markdown implementation (there's no such thing as "official" markdown). The semantics is valid DOM, so in a sense "not our problem". Making it a list item defies the original purpose.

It also seems inappropriate to iron over the work of @danielsidhion and others who have put effort into adding more structure, just because some tool happens not to know that structure. This may appear like a minor thing, but I think it's sort of at the heart of what we're doing with Nixpkgs: we're building a knowledge base, and that's a big data structure. Removing information because some tools can't handle it seems wrong.

Is it possible to disable that particular behavior? Since the other changes look alright (haven't checked everything).
