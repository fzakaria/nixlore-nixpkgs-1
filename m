From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi: IMEs (fcitx5, ibus) not working in rofi
Date: Tue, 04 Mar 2025 23:31:57 +0000
Message-ID: <387025.c2699247472@nixpkgs.nixlore.dev>
In-Reply-To: <387025@nixpkgs.nixlore.dev>
References: <387025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387025#issuecomment-2699247472
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @imsuck,
I've never used IMEs but looking at how it was implemented in rofi I opened this PR: #387135 

👉 Could you try it and let me know if it's enough to make it work for you?

You'll need to use rofi with an override like this:
```nix
pkgs.rofi.override {
  # replace rofi-unwrapped with a package that supports IMEs
  rofi-unwrapped = pkgs.rofi-unwrapped.override { imeSupport = true; };
}
```
Where `pkgs` is a pinned version of nixpkgs that includes my PR.
