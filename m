From: "sakuexe" <sakuexe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Pinned kde application icons go blank after a while
Date: Sat, 14 Dec 2024 10:38:19 +0000
Message-ID: <308252.c2543048917@nixpkgs.nixlore.dev>
In-Reply-To: <308252@nixpkgs.nixlore.dev>
References: <308252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308252#issuecomment-2543048917
X-GitHub-Login: sakuexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone comes across this on Google, I found a work around for this. The original fix was from here: [Plasma 6.1.3: Pinned kde application icons go blank after GC(NixOS)](https://discuss.kde.org/t/plasma-6-1-3-pinned-kde-application-icons-go-blank-after-gc-nixos/19444)

This command will replace the `/nix/store/.../applications/` parts of the icons with `applications:`. This way they are not tied to a specific generation of the packages. It will also reload the plasmashell, so that the changes should be visible right away.

```bash
sed -i 's/file:\/\/\/nix\/store\/[^\/]*\/share\/applications\//applications:/gi' \
      ~/.config/plasma-org.kde.plasma.desktop-appletsrc \
      && systemctl restart --user plasma-plasmashell
```
