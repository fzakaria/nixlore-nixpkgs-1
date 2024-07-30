From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama systemd service hardening is too agressive
Date: Tue, 30 Jul 2024 12:12:26 +0000
Message-ID: <331069.c2258202333@nixpkgs.nixlore.dev>
In-Reply-To: <331069@nixpkgs.nixlore.dev>
References: <331069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331069#issuecomment-2258202333
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check `grep nvidia /proc/devices`, and try adding these strings, prefixed with `char-` to `systemd.services.ollama.serviceConfig.DeviceAllow`?

For me on NixOS 24.05 they show

```
195 nvidia
195 nvidia-modeset
195 nvidiactl
235 nvidia-uvm
236 nvidia-nvswitch
237 nvidia-nvlink
238 nvidia-caps
239 nvidia-caps-imex-channels
```

and the module currently allows the following device types:

```
            "char-nvidiactl"
            "char-nvidia-caps"
            "char-nvidia-uvm"
```
