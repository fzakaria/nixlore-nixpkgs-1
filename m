From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU-cobol is not providing binaries
Date: Tue, 05 Nov 2024 10:43:26 +0000
Message-ID: <353642.c2456832729@nixpkgs.nixlore.dev>
In-Reply-To: <353642@nixpkgs.nixlore.dev>
References: <353642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353642#issuecomment-2456832729
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. It seems the gnu-cobol package is a bit finicky with its outputs for the reason mentioned in the source. Try specifying the build output directly:

```nix
nativeBuildInputs = [ gnu-cobol.bin ];
```

You can do the same in a shell

```bash
nix-shell -p gnu-cobol.bin
```
