From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: wrap binary with libsecret and gpg optionally
Date: Fri, 25 Apr 2025 06:38:53 +0000
Message-ID: <401420.c2829504749@nixpkgs.nixlore.dev>
In-Reply-To: <401420@nixpkgs.nixlore.dev>
References: <401420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401420#issuecomment-2829504749
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how I feel about doing this at all, since libsecret and GPG are optional dependencies.  That is, a user can use oama with only a D-Bus Secret Service, or only a GPG-encrypted file.  For hard dependencies, yes, absolutely pull them in and put them on `$PATH` with `makeWrapper`, so we should do this for `uname`, but I would rather not for `libsecret` and `gpg`.

I agree in principle, but it's not the case that they're _both_ optional. `encryption.tag` in the config has to be set to either `KEYRING` or `GPG`, the former being the default. So the package is in fact broken without either of them.
