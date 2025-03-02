From: "d4ilyrun" <d4ilyrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: 5.5.9 -> 5.5.10
Date: Sun, 02 Mar 2025 18:12:41 +0000
Message-ID: <385002.c2692843399@nixpkgs.nixlore.dev>
In-Reply-To: <385002@nixpkgs.nixlore.dev>
References: <385002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385002#issuecomment-2692843399
X-GitHub-Login: d4ilyrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @d4ilyrun could you please have a look at the linux issues posted by @pbsbot ?

@matteo-pacini The shared libraries do not have their exec bit set. We need to manually set it using `install` inside our installCommands:

```nix
   extraInstallCommands =
    let
      contents = appimageTools.extractType2 { inherit pname version src; };
    in
    ''
      mkdir -p "$out/share/applications"
      mkdir -p "$out/share/lib/miru"
      cp -r ${contents}/usr/share "$out"
      cp -r ${contents}/{locales,resources} "$out/share/lib/miru"
      cp "${contents}/${pname}.desktop" "$out/share/applications/"
      # The shared libraries are read-only by default
      install -m 544 -D -t "$out/lib" ${contents}/usr/lib/*
      substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
    '';
```
