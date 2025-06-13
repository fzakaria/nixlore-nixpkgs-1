From: "amethys7dev" <amethys7dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.generic: Self rpath prefix cannot handle spaces in $PWD
Date: Fri, 13 Jun 2025 14:15:32 +0000
Message-ID: <415892.c2970549110@nixpkgs.nixlore.dev>
In-Reply-To: <415892@nixpkgs.nixlore.dev>
References: <415892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415892#issuecomment-2970549110
X-GitHub-Login: amethys7dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajlekcahdp4 As a workaround in my current shell, this works:
```sh
export NIX_LDFLAGS=(
  "-rpath"
  "/home/v/Projects/VueFusion/Desktop App/outputs/out/lib"
  "-L/nix/store/pc781nmq32h0x7l9zz29dkmaszhih2av-rust-mixed/lib"
  "-L/nix/store/mxyi7nahmxs41d2xnyfx9kvanqh3p706-wayland-1.23.1/lib"
  "[...]" # all of them here
)
```

Somehow, `NIX_LDFLAGS` is stripped of it's array status in bash. If it's kept as an array, it works as expected.

(this behavior is consistent in bash too, zsh is not to blame)
![Image](https://github.com/user-attachments/assets/046adaee-c737-4509-b219-e8bd829685bf)
