From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickwit: Include and reference default config file
Date: Mon, 01 Apr 2024 09:39:03 +0000
Message-ID: <289000.c2029488046@nixpkgs.nixlore.dev>
In-Reply-To: <289000@nixpkgs.nixlore.dev>
References: <289000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289000#issuecomment-2029488046
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fmassot How does / should the `quickwit` binary try to find its config file?

The nix build currently contains only these files:

```
/nix/store/77xky8qgb6mhjqhfy0n6agd97cydbivk-quickwit-0.8.0
/nix/store/77xky8qgb6mhjqhfy0n6agd97cydbivk-quickwit-0.8.0/bin
/nix/store/77xky8qgb6mhjqhfy0n6agd97cydbivk-quickwit-0.8.0/bin/quickwit
/nix/store/77xky8qgb6mhjqhfy0n6agd97cydbivk-quickwit-0.8.0/bin/generate_markdown
```

According to https://quickwit.io/docs/main-branch/get-started/installation#install-script the official installer creates this directory structure:

```
quickwit-{version}
    ├── config
    │   └── quickwit.yaml
    ├── LICENSE_AGPLv3.0.txt
    ├── quickwit
    └── qwdata
```

So I was thinking that adding a `config/quickwit.yaml` to the Nix-built package might do the trick.

But checking with `strace -fye open,openat quickwit run`, `quickwit` does not seem to look for any `config` directory or `quickwit.yaml`.

How does quickwit find its configuration file?
