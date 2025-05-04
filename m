From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Sun, 04 May 2025 12:27:58 +0000
Message-ID: <403469.rc2072605208@nixpkgs.nixlore.dev>
In-Reply-To: <403469.rc2072549490@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.rc2072549490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2072605208
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai/package.nix b/pkgs/by-name/ja/jai/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      name = zipName;
> +      sha256 = "sha256-7S0DFvmiKEvmCT12ukwLu+SSitk4y6BuS6WWCImeOhc=";
> +    };
> +    nativeBuildInputs = [ unzip ];
> +    buildCommand = "unzip $src -d $out";
> +  };
> +  meta = {
> +    description = "Powerful language to write efficient reliable software in simple ways";

> Sorry, I'm not following 😅 could you clarify what specifically you'd like me to do? I'm guessing you don't want me to make the `description` significantly longer, since it's supposed to be fairly short, right?
> 
> > In the end it comes down to one thing: what is the _most useful string_ for someone searching nixpkgs?
> 
> Gotcha; in that case the only actually useful string for searching on Nixpkgs is just the name of the language, right? I can't imagine anyone searching on Nixpkgs for a compiler for a language if they don't already know which language they're looking for. (Unless I'm misunderstanding what you mean?)

AFAICT the description can be useful in three ways:

- Someone who knows the language would search for just the _name_, but might want to verify that they found the right thing. Sometimes there's more than one piece of software with the same or similar names, and they want to distinguish them.
- Someone who knows the language but doesn't know the spelling (or forgot the name altogether) would search for _keywords_ which would hopefully match the description.
- The probably really rare case you mentioned about someone searching for "imperative programming language" or something like that.

"General-purpose statically-typed imperative language to write efficient reliable software in simple ways" should IMO be just "General-purpose statically-typed imperative _programming_ language":

- "efficient", "reliable", and "simple" are just marketing fluff, and could be said to apply to every mainstream language, if used properly.
- "software" is probably redundant since we're talking about a programming language.
- "programming" is a useful term since there are probably lots of packages related to data and natural languages.

At this point, though, you should probably involve someone with the commit bit in any further discussion.
