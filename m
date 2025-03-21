From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-disk: fix missing libstdc++.so.6
Date: Fri, 21 Mar 2025 18:06:57 +0000
Message-ID: <391887.c2744096651@nixpkgs.nixlore.dev>
In-Reply-To: <391887@nixpkgs.nixlore.dev>
References: <391887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391887#issuecomment-2744096651
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it works again.

workaround
```nix
  package = pkgs.yandex-disk.overrideAttrs (final: old:
    with pkgs; let
      p = {
        arch = "x86_64";
        gcclib = "${lib.getLib pkgs.stdenv.cc.cc}/lib";
        sha256 = "sha256-HH/pLZmDr6m/B3e6MHafDGnNWR83oR2y1ijVMR/LOF0=";
        webarchive = "20220519080155";
      };
    in {
      src = fetchurl {
        urls = [
          "https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${final.pname}-${final.version}-1.fedora.${p.arch}.rpm"
          "https://web.archive.org/web/${p.webarchive}/https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${final.pname}-${final.version}-1.fedora.${p.arch}.rpm"
        ];
        sha256 = p.sha256;
      };
      buildInputs = [zlib stdenv.cc.cc];
      builder = writeText "builder.sh" ((builtins.readFile old.builder)
        + ''
          ${patchelf}/bin/patchelf \
            --set-rpath "${zlib.out}/lib:${p.gcclib}" \
            $out/bin/yandex-disk
        '');
    });
```
