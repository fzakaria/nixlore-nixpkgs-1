From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubelet: unable to initialize unpacker: no unpack platforms defined: invalid argument
Date: Sun, 22 Jun 2025 09:14:11 +0000
Message-ID: <414683.c2994064609@nixpkgs.nixlore.dev>
In-Reply-To: <414683@nixpkgs.nixlore.dev>
References: <414683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414683#issuecomment-2994064609
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this working with the following combination of things:
- latest 25.05,
- backported containerd-2.1.3,
- the following bit of configuration:

```nix
      virtualisation.containerd.settings.plugins = {
        "io.containerd.grpc.v1.cri" = {
          containerd.snapshotter = "zfs";
          sandbox_image = "registry.k8s.io/pause:3.10";
        };
        # Above is what I had before.  Below is what I had to add in addition to containerd-2.1.3 to get kubelet working.
        "io.containerd.transfer.v1.local".unpack_config = [
          {
            platform = "linux/amd64";
            snapshotter = "zfs";
          }
        ];
      };
```

My current plan is to babysit #418940 until it gets to into 25.05 and call it a day.
