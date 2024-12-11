From: "Kaukov" <Kaukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caffeine-ng segmentation faults after some time
Date: Wed, 11 Dec 2024 01:00:00 +0000
Message-ID: <364077.c2533376656@nixpkgs.nixlore.dev>
In-Reply-To: <364077@nixpkgs.nixlore.dev>
References: <364077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364077#issuecomment-2533376656
X-GitHub-Login: Kaukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I'm wondering when reading the source code:
```nix
preFixup = ''
    gappsWrapperArgs+=(
      --prefix PATH : ${lib.makeBinPath [ procps xautolock xscreensaver xfce.xfconf xset ]}
    )
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
```

If `xss-lock` is added to the `makeBinPath` array, will it possibly solve the issue? I have no idea how to test this locally, I can do it if someone tells me how.
