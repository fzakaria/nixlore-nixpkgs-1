From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Mon, 30 Mar 2026 16:06:47 +0000
Message-ID: <409306.c4156212004@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-4156212004
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not know to which extent does `LANGUAGE` not rely on any installed locale,

According to my observations (e.g. the GNOME Settings example I provided in my comment, try it yourself!) and my knowledge of the purviews of both gettext and libc in program localization, gettext doesn't depend on locales at all unless we're talking about non-universal charsets, which I'll write about in a moment.

[Gettext docs on LANGUAGE](https://www.gnu.org/software/gettext/manual/html_node/The-LANGUAGE-variable.html) state that LANG needs to be set for other system libraries to localize properly. To understand why they say this, we need to understand what gettext does, and what libc locales do:

- gettext performs translation of program strings, e.g. "Sticky Keys" becomes "Touches rémanentes". It does this through gettext files (usually called NLS) installed with the program.
- locales perform aspects like localizing time and date formats, telephone numbers, names, and so on. See [**locale(7)**](https://man7.org/linux/man-pages/man7/locale.7.html) to understand their entire purview. The only thing there that might matter is that the locale specifies what "yes" and "no" are in the respective language.

Basically, the gettext docs tell you to set LANG so e.g. your time format is 12-hour in the US locale. But that's not a necessity at all. If you live in the US and want addresses and time formats localized to what they would be there, while having your programs be in Bulgarian, then that works perfectly fine, even if you don't have a Bulgarian locale. If this doesn't make sense to you, read the above bullet points again.

gettext explains a lot of this in more detail [here](https://www.gnu.org/software/gettext/manual/gettext.html#Aspects), but there's a couple of issues with it that make it a bit too surgical for the vast majority of people (again, virtually nobody has to care about charsets in the context of localization any more, among other things…). I've mostly summarized the relevant aspects above.

Conclusion being: the present situation is fine. I mostly wrote this out to clarify all the details to those who might be unsure of that.

Now, the charset. Unless you use a non-Unicode locale charset, you can stop reading; I predict this will be of use to precisely 0 people. [This](https://www.gnu.org/software/gettext/manual/html_node/Charset-conversion.html) says that gettext will convert the translated messages from their source encoding (basically always UTF-8) to the encoding of your LC\_CTYPE. Sometimes this is impossible. You can't recode e.g. Bulgarian into Latin-1. But this goes well beyond gettext. Every program that depends on iconv to the current locale needs that to not be misconfigured, and it's not really a good idea to tie that to gettext.

> but if it doesn't in any case, then my suggestion is pointless and the current implementation is good as is **but** `extraLocaleSettings.documentation` :
> 
> [nixpkgs/nixos/modules/config/i18n.nix](https://github.com/NixOS/nixpkgs/blob/7a71fd422935cf6ea2b302b6056bce67c4d55cc8/nixos/modules/config/i18n.nix#L100-L104)
> 
> Lines 100 to 104 in [7a71fd4](/NixOS/nixpkgs/commit/7a71fd422935cf6ea2b302b6056bce67c4d55cc8)
>            Note that if the [`LANGUAGE` 
>            key](https://www.gnu.org/software/gettext/manual/html_node/The-LANGUAGE-variable.html) 
>            is used in this option, it is ignored when computing the locales 
>            required to be installed, because the possible values of this key are 
>            more diverse and flexible then the others. 
> 
> Would benefit from a precision

I would like to agree, but I'm not sure how much that could be done without having to reiterate all the info in my explanation above, and it's probably better to improve the upstream gettext docs and link to that instead. But if anyone wants to do that, I will say: the present comment is incomplete, not wrong. Indeed, LANGUAGE can be things for which no locale exists, like en@shaw.
