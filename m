From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuvc produces weird pkgconfig
Date: Wed, 17 Jan 2024 08:04:29 +0000
Message-ID: <281478.c1895288114@nixpkgs.nixlore.dev>
In-Reply-To: <281478@nixpkgs.nixlore.dev>
References: <281478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281478#issuecomment-1895288114
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Send patch to upstream, workaround:
```nix
      fixed-libuvc = pkgs.libuvc.overrideAttrs (final: attrs: {
        fixupPhase = ''
          ${attrs.fixupPhase or ""}
          sed -i "s#$out//#/#g" $out/lib/pkgconfig/libuvc.pc
          '';
      });
```
