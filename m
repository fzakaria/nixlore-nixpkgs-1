From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add `imapAttrs` and `imapAttrs'`
Date: Sun, 03 Dec 2023 00:31:55 +0000
Message-ID: <270049.rc1412900336@nixpkgs.nixlore.dev>
In-Reply-To: <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
References: <270049@nixpkgs.nixlore.dev> <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270049#discussion_r1412900336
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -523,6 +523,36 @@ rec {
> [...]
> +       imapAttrs (i: name: value: value + i)
> +          { a = 1; b = 1; c = 1; }
> +       => { a = 1; b = 2; c = 3; }
> +
> +     Type:
> +       imapAttrs :: (Int -> String -> a -> b) -> { ... :: a } -> { ... :: b }
> +  */
> +  imapAttrs = f: set:

I was thinking it might be better to call it `imap0Attrs` (see https://github.com/NixOS/nixpkgs/pull/214021#issuecomment-1416262021 why), but I don't think this matters a lot. People should expect 0-indexing from such a function nowadays, so I think this is fine.
