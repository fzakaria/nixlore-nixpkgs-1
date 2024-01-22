From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: fix build
Date: Mon, 22 Jan 2024 23:41:10 +0000
Message-ID: <273677.c1905030494@nixpkgs.nixlore.dev>
In-Reply-To: <273677@nixpkgs.nixlore.dev>
References: <273677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273677#issuecomment-1905030494
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue now seems to be affecting NixOS 23.11, so I think this PR needs to be backported.

The error message gives a clue:
```
WARNING: 'automake-1.16' is missing on your system.
         You should only need it if you modified 'Makefile.am' or
         'configure.ac' or m4 files included by 'configure.ac'.
```

I suspect it needs to run automake because of this phase, which is running before `configurePhase`:
```
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./src/build-aux/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/build-aux/config.guess
```

That said, I'm not sure about this, it's just a guess.
