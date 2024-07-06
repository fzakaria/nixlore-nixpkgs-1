From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turtle: 0.8 -> 0.9
Date: Sat, 06 Jul 2024 07:50:47 +0000
Message-ID: <324976.c2211697148@nixpkgs.nixlore.dev>
In-Reply-To: <324976@nixpkgs.nixlore.dev>
References: <324976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324976#issuecomment-2211697148
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not adding passthru.nautilus-with-turtle, as this should be backported to 24.05, and we have `gnome.nautilus -> nautilus` not backported. And would be better to wait for https://github.com/NixOS/nixpkgs/pull/319535.

Tested with:

```nix
{
  symlinkJoin,
  nautilus,
  nautilus-python,
  turtle,
  makeBinaryWrapper,
}:

symlinkJoin {
  name = "nautilus-with-turtle";
  paths = [
    nautilus
    nautilus-python
    turtle
  ];
  nativeBuildInputs = [ makeBinaryWrapper ];
  postBuild = ''
    wrapProgram $out/bin/nautilus \
      --prefix XDG_DATA_DIRS : $out/share \
      --prefix NAUTILUS_4_EXTENSION_DIR : $out/lib/nautilus/extensions-4 \
      --prefix PATH : $out/bin
  '';
  meta.mainProgram = "nautilus";
}
```
