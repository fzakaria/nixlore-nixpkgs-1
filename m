From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark can't capture packets when running as normal user
Date: Sun, 21 Jul 2024 00:50:43 +0000
Message-ID: <327368.c2241358168@nixpkgs.nixlore.dev>
In-Reply-To: <327368@nixpkgs.nixlore.dev>
References: <327368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327368#issuecomment-2241358168
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a couple of reboots the file permissions and caps suddenly changed to what you'd expect.

`which dumpcap` points to `/run/wrappers/bin/dumpcap`.
`/run/wrappers/bin/dumpcap` previously was a symlink to `/nix/store/56wlcg8nixrcsrgyc0dqfpm0r72ylnwb-wireshark-qt-4.2.5/bin/dumpcap` (similar to wireshark) with `root:root` owner and no caps.

now it is just a direct binary afaict, and it owned by `root:wireshark` with the appropriate caps.

Idk why just rebooting fixed this. I did not even do any rebuilding/updating at all.
