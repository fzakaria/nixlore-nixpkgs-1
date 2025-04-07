From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 07 Apr 2025 09:33:16 +0000
Message-ID: <394620.c2782698338@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2782698338
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I'm not getting that:

```
$ nix build -L -f test.nix -o result
test> /nix/store/0xij14xgvd8j5a3n1faqq6igqs1vq6j0-test
$ nix build -L -f test.nix --rebuild -o result-2
test> /nix/store/0xij14xgvd8j5a3n1faqq6igqs1vq6j0-test
$ cat result
/nix/store/0xij14xgvd8j5a3n1faqq6igqs1vq6j0-test
$ cat result-2
/nix/store/0xij14xgvd8j5a3n1faqq6igqs1vq6j0-test
```

... however:

```
$ nix build -L -f test.nix -o result --option sandbox false
test> /nix/store/2sxhlzly2wvrzbgkhhvbskk1fq36xw56-test
$ nix build -L -f test.nix -o result-2 --rebuild --option sandbox false
test> /nix/store/b736i58dvrhvrz8wqb0wmdk5k81k4ggv-test
```

I guess the sandbox isn't supported by default in darwin? I don't see any reference to the 'final' output path in the environment of the unsandboxed build :confused:
