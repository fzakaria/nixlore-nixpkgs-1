From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghidra package isn't running on macOS?
Date: Tue, 16 Jul 2024 04:44:06 +0000
Message-ID: <327500.c2230009920@nixpkgs.nixlore.dev>
In-Reply-To: <327500@nixpkgs.nixlore.dev>
References: <327500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327500#issuecomment-2230009920
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `nix build nixpkgs.#ghidra` among others (`lib/`, `share/`) the following is available:

```sh
% ls result/{Applications,bin}
result/Applications:
Ghidra.app

result/bin:
ghidra
```

@victorhooi:
* After `nix run ./#build-switch` is the Ghirda.app available in `~/.nix-profile/Applications`?
* Sometimes when installing new command-line tools I need to "refresh" my shell's (zsh) knowledge about changes in `PATH` using `rehash`. Can you try doing the equivalent for your shell or run `which ghirda` a new shell?

ℹ️ Note, that trying to open the application (`open result/Applications/Ghirda.app`) results in the following error:

```
The application cannot be opened for an unexpected reason, error=Error Domain=NSOSStatusErrorDomain Code=-10669 "(null)" UserInfo={_LSLine=4129, _LSFunction=_LSOpenStuffCallLocal}
```

Double-clicking the Ghidra.app in Finder shows an information window that Rosetta needs to be installed, yet running `./result/bin/ghidra` will open and run the application.
