From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 20:03:29 +0000
Message-ID: <284874.c1917796918@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1917796918
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baloo It can't be right that it's impossible to update EFI vars, since the script that generates the variables template works by launching a qemu VM and running a firmware program to update them, and my Windows VM is able to update the boot order. Where are you seeing this issue?

> I don't know if we should build OVMF with a builtin set of keys.

With this change, you still get the empty variable store if you want it. You have to opt in to the default keys by using `OVMF_VARS.ms.fd`. Note that approximately every real world x86 secure boot implementation has these keys and most of the secure boot signing infrastructure revolves around them in some shape or form.
