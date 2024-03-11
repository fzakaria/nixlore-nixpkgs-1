From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: Add authorizedKeyFiles option
Date: Mon, 11 Mar 2024 21:42:52 +0000
Message-ID: <277759.c1989497808@nixpkgs.nixlore.dev>
In-Reply-To: <277759@nixpkgs.nixlore.dev>
References: <277759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277759#issuecomment-1989497808
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs an implementation for systemd initrd as well. You can see the logic for initrd-ssh for systemd lower in the file.

I'm still unsure how the systemd implementation works here. By default, in the systemd implementation, authorizedKeys get copied into `/etc/ssh/authorized_keys.d/root` but where is this defined?

probably in `nixos/modules/services/networking/ssh/sshd.nix`? there is this part which looks like it's producing the file in the initrd:
```
  authKeysFiles = let
    mkAuthKeyFile = u: nameValuePair "ssh/authorized_keys.d/${u.name}" {
      mode = "0444";
      source = pkgs.writeText "${u.name}-authorized_keys" ''
        ${concatStringsSep "\n" u.openssh.authorizedKeys.keys}
        ${concatMapStrings (f: readFile f + "\n") u.openssh.authorizedKeys.keyFiles}
      '';
    };
    usersWithKeys = attrValues (flip filterAttrs config.users.users (n: u:
      length u.openssh.authorizedKeys.keys != 0 || length u.openssh.authorizedKeys.keyFiles != 0
    ));
  in listToAttrs (map mkAuthKeyFile usersWithKeys);
```
probably `u.openssh.authorizedKeys.keys` includes the `boot.initrd.network.ssh.authorizedKeys` somehow?

how to link `u.openssh.authorizedKeys.keyFiles` with my new option `authorizedKeyFiles`?
