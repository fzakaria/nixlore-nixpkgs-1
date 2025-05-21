From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Wed, 21 May 2025 09:23:13 +0000
Message-ID: <409306.c2897242162@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2897242162
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The module should parse LANGUAGE as a list and compile each one.
> 
> Won't work for some values of $LANGUAGE, I think. For example `en` is also a valid value, and its corresponde to a locale is not obvious.

It is, actually:
> In the LANGUAGE environment variable, but not in the other environment variables, ‘ll_CC’ combinations can be abbreviated as ‘ll’ to denote the language’s main dialect. For example, ‘de’ is equivalent to ‘de_DE’ (German as spoken in Germany), and ‘pt’ to ‘pt_PT’ (Portuguese as spoken in Portugal) in this context.

([source](https://www.gnu.org/software/gettext/manual/html_node/The-LANGUAGE-variable.html))

Given this information, I think it’s best to just make it required to specify dialect in `extraLocaleSettings` to simplify matters. So in this context, although en may be valid for gettext, the NixOS module should require en\_US (explicit dialect).
