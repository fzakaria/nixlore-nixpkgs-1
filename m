From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Tue, 02 Apr 2024 22:05:37 +0000
Message-ID: <294032.c2033183656@nixpkgs.nixlore.dev>
In-Reply-To: <294032@nixpkgs.nixlore.dev>
References: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032#issuecomment-2033183656
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stevenewey The `systemd-cryptsetup` unit that starts when the system boots uses the `systemd-ask-password` protocol. You can just use `systemd-tty-ask-password-agent` or `systemctl default` (which is my preference) to respond to the password prompt. In the end, the prompt on the console is actually just a `systemd-ask-password` response.

The wiki is broken. `boot.initrd.systemd.users.root.shell = "/bin/cryptsetup-askpass";` is an oxymoron. The `boot.initrd.systemd.users.root.shell` option only exists with systemd stage 1 but systemd stage 1 has never had `cryptsetup-askpass` because the *correct* thing to use is something that responds to the `systemd-ask-password` protocol.

As for the emergency mode thing, I explained this here: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-1724708072

Finally, the OP claims that `boot.initrd.systemd.users.root.shell` has different behavior from `boot.initrd.network.ssh.shell`, but the two are [literally equivalent](https://github.com/NixOS/nixpkgs/blob/b31b5db8b451752f61d117fdd6e1b7b477a79a20/nixos/modules/system/boot/initrd-ssh.nix#L255), so it's not possible for them to behave differently.
