From: "bptato" <bptato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chawan: `mancha -k` doesn't find results
Date: Sun, 12 Jan 2025 16:37:12 +0000
Message-ID: <346082.c2585809792@nixpkgs.nixlore.dev>
In-Reply-To: <346082@nixpkgs.nixlore.dev>
References: <346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346082#issuecomment-2585809792
X-GitHub-Login: bptato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea then :/
FWIW, mancha (the "new" version, from March 2024) calls man like this:

* if MANCHA_MAN is set, use it
* look for /usr/bin/man, /bin/man, /usr/local/bin/man (in this order)
* if found, use that; otherwise, run /usr/bin/env man

Unless this process resolves to a different `man` binary than what the shell normally finds in PATH, I don't see why it wouldn't work.

By the way, the "old" Perl version (which, it seems, the patch was originally written for) had unconditionally used /usr/bin/man.  Perhaps the "new" version would exhibit a different behavior without the patch?
