From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakasi: avoid an implicit declaration of `exit`
Date: Sun, 29 Dec 2024 10:16:32 +0000
Message-ID: <368909.c2564677104@nixpkgs.nixlore.dev>
In-Reply-To: <368909@nixpkgs.nixlore.dev>
References: <368909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368909#issuecomment-2564677104
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes the build of me. I've discovered the software thanks to this PR.
I have some trouble to make it work though: how can one convert kanjis into kanas ?
` echo "猟" | result/bin/kakasi -k` or `result/bin/kakasi -k 猟` does nothing for me.

As a sidenote, this PR could be an occasion to fix the warning:
```
substituteStream() in derivation kakasi-2.3.6: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'tests/kakasi-1')
substituteStream() in derivation kakasi-2.3.6: WARNING: pattern /bin/echo doesn't match anything in file 'tests/kakasi-2'
substituteStream() in derivation kakasi-2.3.6: WARNING: pattern /bin/echo doesn't match anything in file 'tests/kakasi-3'
substituteStream() in derivation kakasi-2.3.6: WARNING: pattern /bin/echo doesn't match anything in file 'tests/kakasi-8'
substituteStream() in derivation kakasi-2.3.6: WARNING: pattern /bin/echo doesn't match anything in file 'tests/kakasi-9'
```
