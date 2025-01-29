From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams: build failure
Date: Wed, 29 Jan 2025 20:19:55 +0000
Message-ID: <377741.c2622756976@nixpkgs.nixlore.dev>
In-Reply-To: <377741@nixpkgs.nixlore.dev>
References: <377741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377741#issuecomment-2622756976
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit has the message `teams: Fix invalid string escape`.
`nix repl` says the following about escaping:
```
nix-repl> "Foo\ Bar.app"
"Foo Bar.app"

nix-repl> "Foo\\ Bar.app"
"Foo\\ Bar.app"

```
That is, both are valid, but they produce different results.
So I guess my question is, the string escape is supposed to be invalid with respect to what precisely?
