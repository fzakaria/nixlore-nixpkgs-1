From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mediathekview does not start correctly
Date: Sun, 06 Oct 2024 16:33:08 +0000
Message-ID: <346892.c2395500115@nixpkgs.nixlore.dev>
In-Reply-To: <346892@nixpkgs.nixlore.dev>
References: <346892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346892#issuecomment-2395500115
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason is that the JRE needs to be include Java FX.

Something like

```nix
callPackage /path/to/mediathekview {
    jre = (pkgs.jre.override { enableJavaFX = true; });
  };
```
