From: "greed42" <greed42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Thu, 30 Nov 2023 19:07:00 +0000
Message-ID: <262686.c1834389722@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1834389722
X-GitHub-Login: greed42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an identical hang using Packer to produce EC2 EBS images; with a Packer HCL fragment containing:

```
  provisioner "shell" {
    inline = [
        "set -x",
        "nix-channel --add \"https://nixos.org/channels/nixos-23.11\" nixos",
        "nix-channel --update nixos",
        "nixos-rebuild boot",
      ]
    )
  }
```

I'm starting from the NixOS-23.05.555.52869451b83-* AMIs. I can confirm the `NIXOS_SWITCH_USE_DIRTY_ENV=1` workaround works with Packer.
