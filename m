From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu fails to start when told to use bridged networking.
Date: Wed, 15 May 2024 02:56:10 +0000
Message-ID: <311807.c2111486474@nixpkgs.nixlore.dev>
In-Reply-To: <311807@nixpkgs.nixlore.dev>
References: <311807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311807#issuecomment-2111486474
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for reaching out! I was able to re-create this issue and may have found a partial fix to it (I am getting a new error, but I don't know if it's because I am bad at networking or it's NixOS being wierd). Try adding this to your NixOS config: 

```nix
  virtualisation.libvirtd = {
    enable = true;
    allowedBridges = [
      "virbr0"
      "br0"
    ];
  };
```
I was able to isolate at least one of the issues to the way NixOS handles QEMU config, and the fact that QEMU is looking for the `/etc/qemu/bridge.conf` when in bridge mode, which NixOS defines in the libvird module. It would be very helpful if you could provide more info, a full Qickemu output and more info on how you have configured the bridge would be great! 

EDIT: sorry, just saw the guide on bridge networking you followed.
