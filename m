From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsys-ui not seeing opengl
Date: Wed, 22 Nov 2023 18:11:25 +0000
Message-ID: <269215.c1823251557@nixpkgs.nixlore.dev>
In-Reply-To: <269215@nixpkgs.nixlore.dev>
References: <269215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269215#issuecomment-1823251557
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the confusion, I didn't think much before the reply. This has got nothing to do with the nvidia driver, it's mesa. I confirm that nsys-ui works in 11.8 and fails in 12.

The driver location is in the DT_RUNPATH, so it's not just a failed attempt at locating libglvnd:

```
❯ patchelf --print-rpath /nix/store/4scs5f7s9r40lpbdvdkamygzlqhz280z-cudatoolkit-12.0.1/bin/nsys-ui
/run/opengl-driver/lib:...
```
