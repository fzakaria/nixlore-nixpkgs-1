From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename `wrapGAppsHook` to `wrapGAppsHook3`
Date: Sun, 14 Apr 2024 17:17:39 +0000
Message-ID: <303921.c2054125885@nixpkgs.nixlore.dev>
In-Reply-To: <303921@nixpkgs.nixlore.dev>
References: <303921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303921#issuecomment-2054125885
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my understanding is that the eventual goal is to remove `gtk{3,4}` from `wrapGAppsHook` altogether. see the comments inside pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix:
```nix
  propagatedBuildInputs = [ makeWrapper ] ++ lib.optionals isGraphical [
    # TODO: remove this, packages should depend on GTK explicitly.
    gtk3
    librsvg
  ];
```

i'm not sure the precise path to get there has been elaborated. it could be:
1. replace `wrapGAppsHook` with explicit `wrapGAppsHook{3,4}` calls.
  the gtk4 half of that has already been done. the gtk3 part is what this issue would be about.
2. rename the existing `wrapGAppsNoGuiHook` -> `wrapGAppsHook`.
3. port `wrapGAppsHook{3,4}` users back to `wrapGAppsHook`.
4. delete the now unused `wrapGAppsHook{3,4}`.
