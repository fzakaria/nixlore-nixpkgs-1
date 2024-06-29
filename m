From: "garret" <garret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable breaks the boot.initrd.network.ssh.authorizedKeys
Date: Sat, 29 Jun 2024 17:28:34 +0000
Message-ID: <294032.c2198269628@nixpkgs.nixlore.dev>
In-Reply-To: <294032@nixpkgs.nixlore.dev>
References: <294032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294032#issuecomment-2198269628
X-GitHub-Login: garret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erykwieliczko and @farcaller thanks. I followed this [wiki](https://nixos.wiki/wiki/Remote_disk_unlocking) but when I ssh into the host I have to type `cryptsetup-askpass`, followed by the password. This is even when `boot.initrd.systemd.users.root.shell = "/bin/cryptsetup-askpass"` is in my `configuration.nix`. I found this other [wiki](https://wiki.nixos.org/wiki/Remote_disk_unlocking) (is this actually the official one?) where it is suggested to put instead:

```
boot.initrd.network.ssh.postCommands = ''
      # Automatically ask for the password on SSH login
      echo 'cryptsetup-askpass || echo "Unlock was successful; exiting SSH session" && exit 1' >> /root/.profile
    '';
```

Do you think this would be the right way to just login via ssh and insert the password, without typing first `cryptsetup-askpass` and I can delete `boot.initrd.systemd.users.root.shell = "/bin/cryptsetup-askpass"`?
