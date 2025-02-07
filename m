From: "einetuer" <einetuer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Fri, 07 Feb 2025 22:09:48 +0000
Message-ID: <362210.c2644220018@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2644220018
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error Message:
```
Feb 07 22:46:01 yesmachine systemd-nspawn[18128]: ░ Spawning container test on /var/lib/nixos-containers/test.
Feb 07 22:46:01 yesmachine systemd-nspawn[18137]: Selected user namespace base 1492320256 and range 65536.
Feb 07 22:46:01 yesmachine systemd-nspawn[18137]: Failed to mknod(/var/lib/nixos-containers/test/dev/net/tun): Operation not permitted
Feb 07 22:46:01 yesmachine systemd[1]: container@test.service: Main process exited, code=exited, status=1/FAILURE
```

Container config:
```nix
containers.test = {
  privateNetwork = true;
  privateUsers = "pick";

  config = {
    system.stateVersion = "24.05";
  };
};
```

I've also tried this in a very minimal VM. The issue did occur, but when I set `enableTun` it only ran into a different error(`failed to map ids for bind mount invalid argument`). I currently dont have the time to dig into this further, but I'll put the VMs config here as well

```nix
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  users.users.root = {
    uid = 0;
    password = "root";
  };

  containers.test = {
    privateNetwork = true;
    privateUsers = "pick";

    config = {
      system.stateVersion = "24.11";
    };
  };

  system.stateVersion = "24.11";
}
```
