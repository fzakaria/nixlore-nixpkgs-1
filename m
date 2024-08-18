From: "UnsolvedCypher" <UnsolvedCypher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flameshot on Darwin
Date: Sun, 18 Aug 2024 14:32:20 +0000
Message-ID: <334739.c2295283936@nixpkgs.nixlore.dev>
In-Reply-To: <334739@nixpkgs.nixlore.dev>
References: <334739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334739#issuecomment-2295283936
X-GitHub-Login: UnsolvedCypher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within the `/nix/store/fmngwkg2agaczxhdmvxy4crcarm0ac2b-flameshot-12.1.0-unstable-2024-08-02/bin` directory I just see `flameshot.app` rather than the binary itself. Perhaps we need something like this in the installPhase?
```
  installPhase = ''
    if [[ "$hostPlatform.system" == "x86_64-darwin" ]]; then
      # macOS-specific logic
      mkdir -p $out/Applications
      mv Flameshot.app $out/Applications/

      mkdir -p $out/bin
      cat > $out/bin/flameshot <<EOF
      #!/bin/sh
      open $out/Applications/Flameshot.app
      EOF
      chmod +x $out/bin/flameshot
    fi
  '';
  ```
