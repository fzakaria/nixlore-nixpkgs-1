From: "sadovskiy" <sadovskiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nekoray: sing-box TUN doesn't work
Date: Thu, 16 Jan 2025 23:43:08 +0000
Message-ID: <337578.c2597132009@nixpkgs.nixlore.dev>
In-Reply-To: <337578@nixpkgs.nixlore.dev>
References: <337578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337578#issuecomment-2597132009
X-GitHub-Login: sadovskiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same problem. After two days of digging, I found that the `nekobox_core` program must have the `cap_net_admin=ep` flag set to be able to work with the network.
You can check this manually with the `getcap nekobox_core` command. This assumes that you are in the same directory in the command line where this program is. In response, you should see the following `nekobox_core cap_net_admin=ep`. So everything is fine and the flag is assigned to it. But then I encountered the fact that this flag was simply ignored by the system. And I spent a lot of time with this, but found out that the reason was in the mounted file system partition. It turns out that the "Capabilities" system is not compatible with the `nosuid` flag. After I changed the flag, everything worked.

Result
The `setuid bit` and file permissions are ignored if:
1. `NoNewPriv`s is set.
2. The file system is mounted with `nosuid`.
3. The process calling `execve` is traced by `ptrace`.
4. The kernel is booted with the `no_file_caps` option.

Check if you have any of these enabled.

What helped me:
https://sites.google.com/site/fullycapable/inheriting-privilege?authuser=0
https://www.linuxjournal.com/magazine/making-root-unprivileged
https://unix.stackexchange.com/questions/699561/program-cannot-acquire-the-capabilities-it-needs-raw-sockets
https://bbs.archlinux.org/viewtopic.php?id=258253
