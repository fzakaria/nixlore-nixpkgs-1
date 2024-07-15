From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: xwayland-satellite
Date: Mon, 15 Jul 2024 22:52:56 +0000
Message-ID: <315111.c2229569459@nixpkgs.nixlore.dev>
In-Reply-To: <315111@nixpkgs.nixlore.dev>
References: <315111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315111#issuecomment-2229569459
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The integration tests work fine in the nix build chroot, you just need `xwayland` in `nativeBuildInputs` and

```nix
          preCheck = ''
            # Integration tests want to actually talk Wayland
over unix domain sockets.
            export XDG_RUNTIME_DIR="/tmp"
          '';
```
