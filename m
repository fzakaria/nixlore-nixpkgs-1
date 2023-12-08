From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add `imapAttrs` and `imapAttrs'`
Date: Fri, 08 Dec 2023 18:42:27 +0000
Message-ID: <270049.rc1420892542@nixpkgs.nixlore.dev>
In-Reply-To: <270049.rc1412900336@nixpkgs.nixlore.dev>
References: <270049@nixpkgs.nixlore.dev> <270049.rc1412900336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270049#discussion_r1420892542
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

Oh damn yeah, I thought imap was already gone because I couldn't find it in `lib/lists.nix`, but turns out it's still in `lib/deprecated.nix`, which is oddly imported as `lib.misc.*`. Yeah considering that, this should definitely be `imap0Attrs` instead then.
