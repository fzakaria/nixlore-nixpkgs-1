From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Wed, 13 Dec 2023 20:54:58 +0000
Message-ID: <267189.c1854687046@nixpkgs.nixlore.dev>
In-Reply-To: <267189@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#issuecomment-1854687046
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of the use case for shell scripts. Nix is really not a general purpose language. It's slow, hard to test and hard to document. If something can be done with something other than Nix, that should be preferred.

If the bash code is too hard to read, you can also create functions to make it easier, just like Nix:
```bash
warnMsg() {
  echo -en "$(ansi yellow)$(ansi bold)WARN$(ansi reset): "
}

echo "$(warnMsg "WARN"): <some warning>"
```
You can even put that in a separate file or package for re-usability.

Alternatively you can use any other language than bash, which can have even more convenient ways of doing that.
