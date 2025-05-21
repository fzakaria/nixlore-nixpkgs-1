From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Wed, 21 May 2025 09:30:11 +0000
Message-ID: <409306.c2897263791@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2897263791
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For NixOS 25.05 (where no breaking changes are allowed at this point) reverting that commit sounds good.

Hmm since when exactly we are not allowed to perform breaking changes? It's a bit confusing because we already made a breaking change :). Do we have to revert the breakage now according to this ruling?

> I would add an assertion that `i18n.extraLocaleSettings.LANGUAGE‌` is not set.

Another option would be to do that with a warning.

> > In the LANGUAGE environment variable, but not in the other environment variables, ‘ll_CC’ combinations can be abbreviated as ‘ll’ to denote the language’s main dialect. For example, ‘de’ is equivalent to ‘de_DE’ (German as spoken in Germany), and ‘pt’ to ‘pt_PT’ (Portuguese as spoken in Portugal) in this context.
> 
> ([source](https://www.gnu.org/software/gettext/manual/html_node/The-LANGUAGE-variable.html))
> 
> Given this information, I think it’s best to just make it required to specify dialect in `extraLocaleSettings` to simplify matters. So in this context, although en may be valid for gettext, the NixOS module should require en_US (explicit dialect).

In principal I like this direction, but I'm still not convinced that inferring the dialect (e.g in the case of `en`), is possible from within Nix, without knowing a priory the list of available locales (something that would require [IFD](https://nixcademy.com/posts/what-is-ifd-ups-and-downs/)).
