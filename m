From: "jjamesmartiin" <jjamesmartiin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Sat, 21 Jun 2025 13:58:50 +0000
Message-ID: <345590.c2993597558@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-2993597558
X-GitHub-Login: jjamesmartiin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module that @robotfishe posted works for me. I was able to remove `orca-slicer` line from `environment.systemPackages` and that made it so that I only had one copy of OrcaSlicer (the default `orca-slicer` was still broken).


The command that @micartey posted also worked.

```
nix --extra-experimental-features "nix-command flakes" run github:thiagokokada/nix-alien -- $(which orca-slicer)
```

both were tested on NixOS 25.05 using Wayland, Gnome 48, and an Nvidia GPU with drivers.
