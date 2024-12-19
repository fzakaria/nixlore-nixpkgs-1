From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangojuice: fix GTK4 paths
Date: Thu, 19 Dec 2024 22:37:45 +0000
Message-ID: <366578.r2516353575@nixpkgs.nixlore.dev>
In-Reply-To: <366578@nixpkgs.nixlore.dev>
References: <366578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366578#pullrequestreview-2516353575
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This double wraps the binary. We should set `dontWrapGApps = true` and modify the current wrapper like so in order to reuse the arguments from the hook

```nix
  postFixup =
    let
      path = lib.makeBinPath [
        mangohud
        mesa-demos
        vulkan-tools
      ];
    in
    ''
      wrapProgram $out/bin/mangojuice \
        --prefix PATH : ${path} \
        "''${gappsWrapperArgs[@]}"
    '';
```

Alternatively, we could remove the current `postFixup` add make the hook itself use our arguments

```nix
preFixup = ''
  gappsWrapperArgs+=(--prefix PATH : ${path})
'';
```

Up to you
