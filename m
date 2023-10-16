From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwaylandvideobridge: init at 0.2
Date: Mon, 16 Oct 2023 02:48:21 +0000
Message-ID: <261302.rc1360045044@nixpkgs.nixlore.dev>
In-Reply-To: <261302.rc1360005723@nixpkgs.nixlore.dev>
References: <261302@nixpkgs.nixlore.dev> <261302.rc1360005723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261302#discussion_r1360045044
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/xwaylandvideobridge/default.nix b/pkgs/tools/wayland/xwaylandvideobridge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libsForQt5.kpipewire
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  preFixup = ''
> +    wrapQtApp "$out/bin/xwaylandvideobridge"
> +  '';

Yours worked without
```nix
  dontWrapQtApps = true;

  preFixup = ''
    wrapQtApp "$out/bin/xwaylandvideobridge"
  '';
  ```

Then I went back and removed these lines from my version, it also worked. I'm curious what caused this inconsistency 😂. I'll add `mainProgram = "xwaylandvideobridge";`, then figure out if xwaylandvideobridge can be built with [Qt6](https://nixos.wiki/wiki/Qt#:~:text=when%20it%27s%20required.%0A%20%20%27%27%3B%0A%7D-,Migrating%20apps%20from%20Qt5%20to%20Qt6,-Replace%20libsForQt5.callPackage).
