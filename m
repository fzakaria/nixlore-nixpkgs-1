From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Thu, 07 Mar 2024 10:19:47 +0000
Message-ID: <293452.c1983193755@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1983193755
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I forgot to mention the measures I took to ensure a robust migration:

* Only actual undefined references are substituted. The tool gets the exact reference position from eval errors.
* The tool checks that packages evaluate after the change (including `meta` and `passthru`).
* Derivation hashes are compared to ensure they do not change.
* If [`pname` misuse](https://github.com/NixOS/nixpkgs/issues/277994) is detected, the package is skipped.
  * If a blacklist is deemed too risky we can have a whitelist (`version`, `buildInputs`, ...) instead

> Also the following comment from the readme makes me think that this is not rock solid and deeply tested:
> 
> > Warning: Even though the library checks that derivations did not change, skimming the output for errors is a good idea. The program could have incorrectly changed something in meta, passthru, or an expression that is only evaulated under certain conditions.

That text is outdated, I'll remove it. `meta` and `passthru` are now checked. Regarding conditionals, as far as I can see they don't really hide undefined references from the same file (I will check).




> write good tests for it

I should definitely add some. I've been using nixpkgs itself to test the tool, and I can extract some golden tests from it.
