From: "B1kku" <B1kku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing extra tools for Ark in Plasma 6
Date: Sun, 05 Apr 2026 10:26:07 +0000
Message-ID: <311240.c4188666882@nixpkgs.nixlore.dev>
In-Reply-To: <311240@nixpkgs.nixlore.dev>
References: <311240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311240#issuecomment-4188666882
X-GitHub-Login: B1kku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who don't want to polute their `environment.systemPackages` here's an overlay
```nix
prev: final:
{
  kdePackages = prev.kdePackages.overrideScope (
    kdeFinal: kdePrev: {
      ark-wrapped =
        let
          extraTools = with prev; [ unar ];
        in
        prev.symlinkJoin {
          name = "ark-wrapped";
          paths = [ kdePrev.ark ];
          nativeBuildInputs = [ prev.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/ark \
            --prefix-each PATH : ${prev.lib.makeBinPath extraTools};
          '';
        };
    }
  );
}
```
