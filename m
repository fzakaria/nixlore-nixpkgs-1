From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emulationstation-de
Date: Sat, 05 Apr 2025 13:25:20 +0000
Message-ID: <380330.c2780723244@nixpkgs.nixlore.dev>
In-Reply-To: <380330@nixpkgs.nixlore.dev>
References: <380330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380330#issuecomment-2780723244
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, i still don't get it, why does libgit2 input matters? Does it mean currently libgit2 in unstable are currently broken? @bath6 

I also did this to make sure libgit2 doesn't get applied globally for unstable

```nix
(pkgs.unstable.emulationstation-de.overrideAttrs (oldAttrs: {
  buildInputs = pkgs.lib.lists.remove pkgs.unstable.libgit2 oldAttrs.buildInputs ++ [
    pkgs.libgit2
  ];
}))
```

After installing, search it by typing es-de on terminal or on desktop.
