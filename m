From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert launcher license/distribution issues
Date: Wed, 10 Jan 2024 17:15:56 +0000
Message-ID: <279226.c1885268199@nixpkgs.nixlore.dev>
In-Reply-To: <279226@nixpkgs.nixlore.dev>
References: <279226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279226#issuecomment-1885268199
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eli-schwartz You spread this all over the web. I see that your personal preference is copyleft, however spreading bad press just because you dont like the licencse is not fair and plain immoral imho.

You are factually wrong about my thought processes and personal feelings.

I respect the right of software developers to license or relicense their personal work as they wish -- I have zero respect for software developers who commit copyright infringement against third-party contributions by claiming they are legally permitted to relicense copyleft software that they don't own.

> The contributions have all been modularized. Licensing is all fine afaik. No infringement. If you think otherwise please let me know and _please_ stop FUD.

When dealing with other people's property that you are not allowed to use, the ideal scenario if you cannot contact each person and get a copyright assignment or an unlimited personal license (to reuse, copy, distribute as though it were your own) is to hire a copyright lawyer to ensure that you are fulfilling your legal requirements. Failing that, you get to be your own lawyer but without the training in copyright law.

You do need to verify what was contributed and that no traces remain. You also need to reassure potential users that this has been done.

No one believes a word out of the mouth of someone that proudly proclaims "I don't understand copyright, so I'm going to write my own license to protect my rights that the GPL already gives me", and then deletes the discussion when users raise their concerns. Deleting the issue sends a very loud and clear message to users, and it's not a polite message.


> > (possibly illegitimately)
> 
> ```bash
> ~/albert/plugins $ find .  |while read i ; do git blame "$i" | grep -v "Manuel Schneider" ;done 2> /dev/null |wc -l
> 1349
> ```
> ```bash
> ~/albert $ find src include | while read i ; do git blame "$i" | grep -v "Manuel Schneider" ;done 2> /dev/null| wc -l
> 0
> ``` 

I'm not sure what you think `git blame` is, but it does not tell you what license the code is under.

This is readily apparent to anyone that knows what *precisely*, git blame actually does.

If you want to know whether the code contains someone else's legally significant GPL contribution, you need to perform a proper review.

> Eli is right in one point though: Distribution is somewhat cumbersome due to the GPL. IANAL but the GPL licensed plugins probably have to go into a separate package simply because the GPL requires it, because afaik GPL is not compatible with non copyleft licenses. 

The GPl explicitly forbids "combined works" containing code incompatible with the GPL. Combining a GPL licensed plugin with a program that is not GPL compatible (such as a proprietary freeware license) is a combined work. The general rule of thumb is that use of "APIs" or "linking" means it's a combined work. The standard workaround for this is to communicate with software under an incompatible license by invoking the incompatible software as an externally forked disk executable, and only using the standard output stream (which is content that the software produces; much like using Microsoft Word to write a school essay doesn't mean that your school essay belongs to Microsoft).

Note that it also depends what sort of information is actually being communicated via rpc: https://www.gnu.org/licenses/gpl-faq.en.html#MereAggregation

Keep in mind that the GPL was written by "actual for real lawyers" with the explicit intent of treating plugins as a technology which authors of nonfree software often try to use to "nefariously circumvent their obligations when incorporating GPL code into their program.

In short: albert plugins that use the GPL (whether the plugin code is GPL or whether it links to a GPL library) are illegal to distribute in binary form, even in a separate package.

I would like to think that they're illegal to distribute in source form as well, but I'm not sure that's actually legally the case... it's an unethical attempt to violate the spirit of the law anyway, so, boo.

...

Note that the LGPL exists explicitly for the case where authors of software would like to write GPL software but also wish to allow proprietary software to use the GPL stuff. The LGPL solves this use case by permitting linking an LGPL shared library with proprietary (and other non-GPL) software, as long as the user has the right to modify, redistribute, etc. the shared library (and use the proprietary program in combination with the updated version of the shared library).

The authors of the LGPL explicitly note that it is only intended to be used in cases where the Free Software Movement's goals of promulgating Free Software are better served by providing Free Software alternatives to proprietary libraries. e.g. media codecs designed to compete with proprietary alternatives, where wide community adoption is key, even when that means convincing proprietary software to adopt an LGPL dependency.
