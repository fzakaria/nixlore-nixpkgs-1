From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Fri, 26 Jan 2024 06:20:25 +0000
Message-ID: <283290.c1911544346@nixpkgs.nixlore.dev>
In-Reply-To: <283290@nixpkgs.nixlore.dev>
References: <283290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283290#issuecomment-1911544346
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `wordlists` is not the correct word imho. As also those already deployed similar packages that store files in `wordlists` I think that the correct folder should be `payloads` instead of `wordlists`.

I'm a bit confused whether you're saying you'd like to move the stuff to `payloads` in the other packages as well, or whether you're saying "considering the contents of the other packages, this is different". But I think I see where you're coming from. Most of the lists here are not lists of words in the normal sense.

However, I thought there was a sort of convention for lists meant for fuzzing (in contrast to `/share/dict` meant for language stuff), that would be nice to follow. Inside of kali linux' [`wordlists`](https://www.kali.org/tools/wordlists/) package, there are some files that are not raw lists of words, but things like colon separated user password pairs. The [AUR `wordlists` package](https://aur.archlinux.org/packages/wordlists) even includes the entirety of [SecLists](https://github.com/danielmiessler/SecLists/tree/master) which has a bunch of SQL statements, regexes, shellscripts and so on (although that might be just a personal preference of the author, there's also the [AUR `seclists` package](https://aur.archlinux.org/packages/seclists) which puts it in `/share/seclists`)

What do you think?

> People that are using this don't want to compile this since it's made for quick use. Having to compile it wouldn't make that much sense imo.

Makes sense, let's leave it as is.
