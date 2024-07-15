From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: xwayland-satellite
Date: Mon, 15 Jul 2024 22:55:42 +0000
Message-ID: <315111.c2229577497@nixpkgs.nixlore.dev>
In-Reply-To: <315111@nixpkgs.nixlore.dev>
References: <315111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315111#issuecomment-2229577497
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the way it's packaged in d38f87d88a4fc5a63a9162157a086c377e96ad2d makes xwayland-satellite crap out unless you by chance happen to have Xwayland in PATH. You want something like

```nix
          postInstall = ''
            wrapProgram $out/bin/xwayland-satellite \
              --prefix PATH : ${pkgs.lib.makeBinPath (with pkgs; [ xwayland ])}
          '';
```
