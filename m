From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cpufrequtils
Date: Mon, 07 Oct 2024 07:56:40 +0000
Message-ID: <346792.c2396188385@nixpkgs.nixlore.dev>
In-Reply-To: <346792@nixpkgs.nixlore.dev>
References: <346792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346792#issuecomment-2396188385
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re. the GPG signature: That signature is against the uncompressed tar file, not any of its compressed variants -- you need to decompress before verifying. It looks fine to me:
```
$ gpg --verify cpufrequtils-008.tar.sign cpufrequtils-008.tar     
gpg: Signature made Sun 07 Jun 2015 09:08:26 AM CDT
gpg:                using RSA key 9A9760894C8DA30D
gpg: Good signature from "Dominik Brodowski <mail@dominikbrodowski.net>" [unknown]
gpg:                 aka "Dominik Brodowski <law@dominikbrodowski.net>" [unknown]
gpg:                 aka "Dominik Brodowski <linux@dominikbrodowski.net>" [unknown]
```
I've taken an independent look at the 2 versions of cpufrequtils-008.tar.gz. It turns out that decompressing them produces byte-for-byte the same tar file; the difference is purely in the details of the gzip wrapper.

The gzip wrappers differ by compression datetime (a field that gzip includes in its files), and the newer file is slightly smaller i.e. better compressed. It seems likely that Debian simply recompressed it with more aggressive gzip parameters.

With that in mind, I believe it's safe for nixpkgs to just update the hash to the changed file in this case.

Longer-term, it *is* annoying that Debian (at least on this mirror?) swaps out files like this breaking hashes to their URLs, even with changes that are inconsequential. If we could find more stable mirrors of this code to use in nixpkgs, that would be nice.
