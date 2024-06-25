From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpt4all-cuda: No cuda acceleration
Date: Tue, 25 Jun 2024 12:23:03 +0000
Message-ID: <321928.c2188793808@nixpkgs.nixlore.dev>
In-Reply-To: <321928@nixpkgs.nixlore.dev>
References: <321928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321928#issuecomment-2188793808
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small overlay wrapper in case anyone have this issue also:
```Nix
      (self: super: {
        gpt4all-cuda = super.gpt4all-cuda.overrideAttrs (oldAttrs: rec {
          postInstall =
            ''
              wrapProgram $out/bin/chat \
                --set LD_LIBRARY_PATH "/run/opengl-driver/lib"
            ''
            + (oldAttrs.postInstall or "");
        });
      })
      
```

Probably something similar required for amd card.
