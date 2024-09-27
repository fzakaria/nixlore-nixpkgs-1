From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd service fails to start on unstable
Date: Fri, 27 Sep 2024 15:37:34 +0000
Message-ID: <344901.c2379565601@nixpkgs.nixlore.dev>
In-Reply-To: <344901@nixpkgs.nixlore.dev>
References: <344901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344901#issuecomment-2379565601
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running the exact same Nixpkgs pin on my systems without any issue, I can't reproduce this.

This log output  is… …pretty terse. I'm not 100% sure on what it's failing on. There's sadly no trivial way to raise the min log level and get the debug logs without patching the cargo.toml file and recompiling the project. See https://docs.rs/slog/latest/slog/#notable-details

Alternatively, you could try to strace the process to figure out what it's trying to do before throwing this error.

Did you try to set

```nix
services.nscd.enableNsncd = false;
```

in your NixOS config to see if the boot can go further?
