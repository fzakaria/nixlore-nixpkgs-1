From: "johannlejeune" <johannlejeune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: veracrypt: fails to open an encryted file
Date: Sun, 26 Jan 2025 11:30:12 +0000
Message-ID: <376743.c2614335006@nixpkgs.nixlore.dev>
In-Reply-To: <376743@nixpkgs.nixlore.dev>
References: <376743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376743#issuecomment-2614335006
X-GitHub-Login: johannlejeune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the issue stems from this commit: [veracrypt/VeraCrypt@2cca2e1](https://github.com/veracrypt/VeraCrypt/commit/2cca2e1dafa405addc3af8724baf8563f352ac1c)

Makes sense, `Process::FindSystemBinary` is looking for a `sudo` binary in a list of predefined default dirs, but on Nix that binary is not in one of these dirs :thinking: 
`sudo` is just one example, they're doing the same for every binary they're using (`fsck`, terminals, `open`, `umount`, etc.).

What does this mean for us, Nix users? Should the package include a patch to add `/run/wrappers/bin` and `/run/current-system/sw/bin/` to the default dirs?

(continued from #375821)
