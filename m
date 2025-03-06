From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable on darwin
Date: Thu, 06 Mar 2025 06:21:49 +0000
Message-ID: <387488.c2702920501@nixpkgs.nixlore.dev>
In-Reply-To: <387488@nixpkgs.nixlore.dev>
References: <387488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387488#issuecomment-2702920501
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the final solution that worked for me

```
    (openscad-unstable.overrideAttrs (old: {
      cmakeFlags = old.cmakeFlags or [ ] ++ [
        "-DUSE_QT6=OFF"
      ];
      doCheck = false;
      postInstall = ''
        mkdir $out/Applications
        mv $out/bin/*.app $out/Applications
        rmdir $out/bin || true
      '';
    }))

```
