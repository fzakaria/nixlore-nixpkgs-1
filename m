From: "wellWINeo" <wellWINeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.transmission: Service fails to launch
Date: Wed, 11 Jun 2025 18:05:09 +0000
Message-ID: <410761.c2963723726@nixpkgs.nixlore.dev>
In-Reply-To: <410761@nixpkgs.nixlore.dev>
References: <410761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410761#issuecomment-2963723726
X-GitHub-Login: wellWINeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'd recently updated to nixos 25.05 and got this error:

```
Jun 11 20:56:06 nixpi systemd[1]: Starting Transmission BitTorrent Service...
Jun 11 20:56:06 nixpi (n-daemon)[4360]: Failed to create an id-mapped mount: Device or resource busy
Jun 11 20:56:06 nixpi (n-daemon)[4360]: transmission.service: Failed to set up mount namespacing: /run/transmission: Device or resource busy
Jun 11 20:56:06 nixpi (n-daemon)[4360]: transmission.service: Failed at step NAMESPACE spawning /nix/store/52bz4jc6vr101i33vnsqbclqpr3s6sbx-transmission-4.0.6/bin/transmission-daemon: Device or resource busy
Jun 11 20:56:06 nixpi systemd[1]: transmission.service: Main process exited, code=exited, status=226/NAMESPACE
Jun 11 20:56:06 nixpi systemd[1]: transmission.service: Failed with result 'exit-code'.
Jun 11 20:56:06 nixpi systemd[1]: Failed to start Transmission BitTorrent Service.
```

I'd thought it would be proper to post it here instead of creation new issue. If i'm wrong, i'll create separate issue

UPD:
I used "nobody" and "nogroup" for transmission (yes, it's wrong, but still). After changing to a different user and group, everything worked fine
