From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options.filterOptions
Date: Wed, 13 Mar 2024 20:02:15 +0000
Message-ID: <295337.rc1523847301@nixpkgs.nixlore.dev>
In-Reply-To: <295337.patch.adc61bd37010@nixpkgs.nixlore.dev>
References: <295337@nixpkgs.nixlore.dev> <295337.patch.adc61bd37010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295337#discussion_r1523847301
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -466,6 +467,57 @@ rec {
>        ${concatMapStringsSep "\n" (defFile: "  - ${defFile}") opt.files}
>      '';
>  
> +  /**
> +    Filters an options tree.

This is very minimal. It's good to have "tree", but what does it do? How is the callback used?

Something like:

Filters an option tree, such that the returned tree only contains the options for which the callback returns `true`.

Arguments passed to the callback are:
- The option path, as a list of strings representing the attribute names.
- The option declaration at that path.

It is not possible to prune entire branches of the option tree in one go, as the callback is only invoked for each option (leaf).

------

Question: doesn't this leave empty branches behind?
