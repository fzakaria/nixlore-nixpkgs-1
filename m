From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jfsutils: not reproducible
Date: Thu, 21 Mar 2024 12:50:28 +0000
Message-ID: <276433.c2012205304@nixpkgs.nixlore.dev>
In-Reply-To: <276433@nixpkgs.nixlore.dev>
References: <276433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276433#issuecomment-2012205304
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is always jfs fsck

`objdump -t`:
A (correct):
![image](https://github.com/NixOS/nixpkgs/assets/54859825/f88f21b3-7d7c-4991-9dc9-3584090f5cf0)
B (incorrect):
![image](https://github.com/NixOS/nixpkgs/assets/54859825/946f39f0-93bf-4e9f-a57f-9a58e277eaff)

Looks like really broken toolchain (UB?), but... It reproduces with LLVM toolchain, with GNU toolchain built with -ftrivial-auto-var-init=zero..

I'll try `dontStrip = true;` now
