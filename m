From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Mon, 28 Oct 2024 04:26:43 +0000
Message-ID: <347222.c2440525203@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440525203
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On another topic: why not repackage the binary provided by the github-project of zen browser instead of building the whole thing from scratch?

Building from source aligns with Nix's reproducibility idea: if it can be built in some environment, then it should work fine in that environment. For Zen, finding an efficient way to build it might take a while. In the meantime, you can use a flatpack version

```
flatpak install flathub io.github.zen_browser.zen
```

I tried and it's working fine (the generic version is expected to be slower than building it from the source) just need to [enable flatpak on NixOS](https://nixos.org/manual/nixos/stable/index.html#module-services-flatpak)
