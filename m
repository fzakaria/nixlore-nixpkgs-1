From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Tue, 21 May 2024 08:54:01 +0000
Message-ID: <279009.c2122113947@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009#issuecomment-2122113947
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll test this later on my NixOS machine. Maybe the nix provided Qemu is unable to find the EGL implementation on my Debian Testing machine. My graphics stack-fu is weak.

Works fine on my NixOS machine.

```
$ echo $XDG_SESSION_TYPE
wayland
$ lspci | grep -i VGA
00:02.0 VGA compatible controller: Intel Corporation CometLake-S GT2 [UHD Graphics 630] (rev 03)
```

I'm not sure whether running nixosTests from non-NixOS is a supported usecase. It would be a shame to hamstring ourselves (see the workarounds that this PR removes) to a lowest-common denominator of QEMU support. Is there a way to get working OpenGL passthrough from QEMU, when run via nix-build on a non-NixOS distro?
