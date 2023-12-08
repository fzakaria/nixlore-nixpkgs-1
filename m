From: "npry" <npry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosConfigurations with `environment.noXlibs` can't be built with `nixos-rebuild build-vm`
Date: Fri, 08 Dec 2023 06:01:25 +0000
Message-ID: <265675.c1846591842@nixpkgs.nixlore.dev>
In-Reply-To: <265675@nixpkgs.nixlore.dev>
References: <265675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265675#issuecomment-1846591842
X-GitHub-Login: npry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root of the problem is that `ffado` builds its gui mixer application along with the library and hence unconditionally pulls in Qt. The proximal cause is 0feb32794a52d271b13b9a131f7629ecc8bc7659.

My overlay workaround (still building, but it seems like it's going to succeed):

```nix
final: prev: {
  pipewire = prev.pipewire.override { ffadoSupport = false; };
}
```

(For the record, I'm strongly in favor of keeping `noXlibs` -- I've had breakages every once in a while, but it's important to me that I keep system closure sizes minimal, and the x11 bloat is substantial)
