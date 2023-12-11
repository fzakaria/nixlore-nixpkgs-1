From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `man` page of `GNU parallel`
Date: Mon, 11 Dec 2023 22:56:37 +0000
Message-ID: <273650.c1851024677@nixpkgs.nixlore.dev>
In-Reply-To: <273650@nixpkgs.nixlore.dev>
References: <273650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273650#issuecomment-1851024677
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The parallel package has [multiple outputs for its binary, documentation, and man-pages](https://hydra.nixos.org/build/243591569#tabs-details). Entering a shell with *nix-shell* will only use the output for the binaries. You can use the following to pull in the output for the man-pages too:

```bash
nix-shell -p parallel parallel.man
```

This will allow you to run `man parallel`.

See also: https://discourse.nixos.org/t/missing-man-pages/4680/6
