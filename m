From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Sat, 28 Feb 2026 13:02:04 +0000
Message-ID: <375220.c3977138803@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3977138803
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since 36b1f952020ab7b216d9610ffbd39a1845555a19:
- added missing `runHook`s

Interdiff
```
1:  36b1f952020a ! 1:  2c659ae7aa25 crc-reveng: init at 3.0.6
    @@ pkgs/by-name/cr/crc-reveng/package.nix (new)
     +  ++ (if stdenv.hostPlatform.is64bit then [ ./configure_for_64_bit_system.patch ] else [ ]);
     +
     +  installPhase = ''
    ++    runHook preInstall
    ++
     +    install -D reveng -t $out/bin
    ++
    ++    runHook postInstall
     +  '';
     +
     +  meta = {
```
