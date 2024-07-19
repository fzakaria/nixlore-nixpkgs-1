From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Fri, 19 Jul 2024 00:29:43 +0000
Message-ID: <314998.c2237810749@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2237810749
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever Thank you, that's interesting to know. I was thinking about submitting a PR next that changes the binfmt module to make that the default, but I guess I have to think about that. 

Just FYI, not setting `matchCredentials` breaks e.g. emulated sudo:
```
sudo: effective uid is not 0, is /usr/bin/sudo on a file system with the 'nosuid' option set or an NFS file system without root privileges?
```
and I'm not sure it doesn't possibly have security implications.

(Looking around, [multiarch/qemu-user-static](https://github.com/multiarch/qemu-user-static) doesn't set it, debian's qemu-user-static does. I'll have to dig. But yeah, after this PR gets merged.)
