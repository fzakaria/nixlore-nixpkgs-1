From: "MichaelBrunn3r" <MichaelBrunn3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `isabelle vscode` fails to open
Date: Fri, 17 Oct 2025 12:36:34 +0000
Message-ID: <275159.c3415405328@nixpkgs.nixlore.dev>
In-Reply-To: <275159@nixpkgs.nixlore.dev>
References: <275159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275159#issuecomment-3415405328
X-GitHub-Login: MichaelBrunn3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got Isabell2025 working on the latest unstable version. It's just unable to find some libraries, so we only need to set the LD_LIBRARY_PATH.

Here is very hacky example which only works on my machine. I just grabbed the paths to the required libraries on my system:
```
> export LD_LIBRARY_PATH=/nix/store/jiq7mpy2fmf92bwvzbkqzr443ysr2x1q-code-1.104.1-fhsenv-rootfs/usr/lib64/:/nix/store/fj1yximckgxvwmn5cbcdv3wkpcx2hb6a-libdrm-2.4.124/lib/:/nix/store/sg0rg4f0hzm0vhfxys0xiiyd0gspy39c-gtk+3-3.24.49/lib/
> isabelle vscode
```

A non-exhaustive list of required libraries:
- libgobject-2.0.so.0
- libdrm.so.2
- libgtk-3.so.0

It immediately crashes when trying to open a file or directory, probably permission problems. But launching the integrated VSCodium in your working directory (e.g. `isabelle vscode .`) works like a charm.
