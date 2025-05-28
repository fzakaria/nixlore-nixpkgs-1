From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Wed, 28 May 2025 11:19:10 +0000
Message-ID: <392804.r2874612762@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#pullrequestreview-2874612762
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. Changes look okay. Tested the following, as well as GNOME VM:

```Shell
nix-build -A nixosTests.gnome -A nixosTests.gnome-flashback -A nixosTests.gnome-xorg -A nixosTests.nixos-generate-config
nix-build nixos/release.nix -A manual.x86_64-linux
```

`nix-build -A nixosTests.gnome-extensions` fails to evaluate but that is also the case on master.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
