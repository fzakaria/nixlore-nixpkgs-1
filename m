From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: remove dependencies on build time only dependencies
Date: Fri, 12 Sep 2025 17:49:31 +0000
Message-ID: <423266.c3286320104@nixpkgs.nixlore.dev>
In-Reply-To: <423266@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266#issuecomment-3286320104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [salsa.debian.org/php-team/php/-/blob/debian/main/8.4/debian/patches/0033-In-phpize-also-copy-config.guess-config.sub-ltmain.s.patch?ref_type=tags](https://salsa.debian.org/php-team/php/-/blob/debian/main/8.4/debian/patches/0033-In-phpize-also-copy-config.guess-config.sub-ltmain.s.patch?ref_type=tags)
> 
> This link gives me 404.
> 
> Also, could you use commits instead of branches so that in the future, we can see which version this was based on?

Updated that. The ref_type=tags broke the link which is odd, I did not add that query string myself.

> On further though, while unvendoring is always nice, the patch is quite large and not very upstreamable. Would moving the build directory to `dev` output and patching only the [path in phpize](https://github.com/php/php-src/blob/64e2832bc8065f24c4d273075608f33826c71fd8/scripts/phpize.in#L7) work?

That is a very good idea!

> Can you give a rationale for why the copy-libtool-files-... patch is needed in the first place, please?

I was searching for a way to reduce the dependency on bison, libtool and all the other build time only tools from the final runtime and that was the first thing I found as compiling extensions requires those files so the path cannot be just nuked.

> So I don't really understand why the surroundings, short of the rm in line 339 are needed?

I just copied everything from Debian 😓
