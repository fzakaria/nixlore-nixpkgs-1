From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hedgedoc (when patched in patchPhase)
Date: Fri, 28 Jun 2024 12:40:30 +0000
Message-ID: <319853.c2196819592@nixpkgs.nixlore.dev>
In-Reply-To: <319853@nixpkgs.nixlore.dev>
References: <319853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319853#issuecomment-2196819592
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ cd ~/repos/nixpkgs
$ git checkout 89c49874fb15f4124bf71ca5f42a04f2ee5825fd
$ nix build $(nix eval --raw --apply "$(cat hedgedoc.nix)" .#hedgedoc)^out
```
Contents of `hedgedoc.nix`
```nix
hedgedoc:
(hedgedoc.overrideAttrs(oldAttrs: {
  prePatch = ''
    # Surely this can't cause anything serious to happen, right?
    # This literally does nothing to the source code. Look ma, no hands!
    echo "hello there"
  '';
})).drvPath
```
