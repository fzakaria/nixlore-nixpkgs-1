From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Tue, 27 Aug 2024 21:14:52 +0000
Message-ID: <334700.c2313592740@nixpkgs.nixlore.dev>
In-Reply-To: <334700@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#issuecomment-2313592740
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `runtimeInputs` will work in this case, but if that doesn't, we can wrap the executable with the PATH:

```nix
  nativeBuildInputs = [ makeWrapper ];

  runtimeInputs = [
    ffmpeg
    feh
    imagemagick_light
    lz4
  ];

  postFixup = ''
    substituteInPlace $out/bin/reSnap \
      --replace-fail "\$0" "reSnap"

    wrapProgram $out/bin/reSnap \
      --set PATH "${lib.makeBinPath finalAttrs.runtimeInputs}"
  '';
```
