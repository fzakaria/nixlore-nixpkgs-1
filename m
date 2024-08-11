From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs-macport hangs during dumping (`temacs`)
Date: Sun, 11 Aug 2024 19:00:10 +0000
Message-ID: <333731.c2282856414@nixpkgs.nixlore.dev>
In-Reply-To: <333731@nixpkgs.nixlore.dev>
References: <333731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333731#issuecomment-2282856414
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good (?) news.  I followed these steps:
1. Uninstalled nix-darwin by running `darwin-uninstaller`.
2. Uninstalled nix according to https://nix.dev/manual/nix/2.22/installation/uninstall#macos.
3. Reinstalled nix using https://github.com/DeterminateSystems/nix-installer.
4. Reinstalled nix-darwin: https://github.com/LnL7/nix-darwin?tab=readme-ov-file#step-2-installing-nix-darwin.

And the build succeeds, not only for 29.1 but also for the not yet officially released 29.4, as I was originally trying to do.

I am not sure what this did other than clearing away old cruft from my nix installation (I did not always use flakes) and upgraded my version of nix beyond `nixVersions.stable`:

```console
λ nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/dxfjmv6mq4rndmbhc6fc5bpw92avbjxk-source`
```

Thanks for your help.
