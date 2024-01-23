From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dovecot: do not include empty sieve_extensions and sieve_global_extensions
Date: Tue, 23 Jan 2024 06:20:05 +0000
Message-ID: <283109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283109
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First try [https://github.com/NixOS/nixpkgs/pull/281915](https://github.com/NixOS/nixpkgs/pull/281915) failed because everyone was missing missing newlines...

This PR squashes all the previous commits and adds proper newlines.

@2xsaiko @dotlambda @h7x4 terribly sorry for the noise

This time I properly built my local config from this version and the config comes out as this:
```
plugin {
  sieve_plugins = sieve_imapsieve sieve_extprograms
sieve_extensions = +notify +imapflags +vnd.dovecot.filter
sieve_global_extensions = +vnd.dovecot.environment +vnd.dovecot.pipe
```

Looks alright and works on my server

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283109
base-commit: ad4177303969f450b7340c8148b2878f42dc46c1
