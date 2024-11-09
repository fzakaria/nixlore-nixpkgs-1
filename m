From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg crashes at startup, starting graphical session impossible
Date: Sat, 09 Nov 2024 12:40:33 +0000
Message-ID: <352328.c2466199703@nixpkgs.nixlore.dev>
In-Reply-To: <352328@nixpkgs.nixlore.dev>
References: <352328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352328#issuecomment-2466199703
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cxandru I had the same issue; I fixed it by swapping from `services.xserver.videoDrivers = [ "intel" ];` to the `"modesetting"` driver. Adding `Option "DRI" "crocus"` to `services.xserver.deviceSection` then also seems to have worked fine, judging by the xorg log:
```
[  1584.081] (II) modeset(0): [DRI2] Setup complete
[  1584.081] (II) modeset(0): [DRI2]   DRI driver: crocus

...

[  1584.103] (II) AIGLX: Loaded and initialized crocus
```

(although I guess it might have been using crocus to begin with)
