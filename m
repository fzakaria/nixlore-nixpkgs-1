From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Wed, 12 Mar 2025 07:54:01 +0000
Message-ID: <389088.c2716958767@nixpkgs.nixlore.dev>
In-Reply-To: <389088@nixpkgs.nixlore.dev>
References: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088#issuecomment-2716958767
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if there is something missing but I did specify these settings:

Apologies, I missed that!

Can you also reproduce this in a VM? I.e. you could try

```nix
{
  vmname = {
    # Nixos config to trigger the problem
  };
}
```

then

```
NIX_PATH=nixpkgs=/path/to/the/nixpkgs/you/use nixos-build-vms vm.nix
```

That way I could reuse the expression and debug.

> If I create /run/redis manually, the command works. But the systemd service still fails with systemd[1]: podman-redis.service: Failed with result 'protocol'.

Is this the only line from systemd you get?

> But I also see this error (Error: creating idfile: open /run/redis/ctr-id: no such file or directory) if I start the service manually which might be related to

Well, the directory is created by systemd for the unit. So you'd have to create it yourself when running the unit manually.
