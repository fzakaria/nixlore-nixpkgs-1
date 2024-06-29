From: "decromo" <decromo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: `compat add` adds the unwrapped executable
Date: Sat, 29 Jun 2024 18:20:11 +0000
Message-ID: <295902.c2198284179@nixpkgs.nixlore.dev>
In-Reply-To: <295902@nixpkgs.nixlore.dev>
References: <295902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295902#issuecomment-2198284179
X-GitHub-Login: decromo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapProgram` provides a `--inherit-argv0` argument; curiously it doesn't work here (maybe I used it wrong), the wrapped script's `$0` is still set to itself with this if applied like this:
```nix
steamtinkerlaunch.overrideAttrs (old: { postInstall = "${lib.strings.removeSuffix "\n" old.postInstall} --inherit-argv0''; })
```


Your proposed solution would be the best, but while we wait for upstream I'll share my working (but not heavily tested) workaround for anyone who stumbles upon this:
```nix
environment.systemPackages = [
  (steamtinkerlaunch.overrideAttrs (old: {
        postInstall = ''substituteInPlace $out/bin/steamtinkerlaunch --replace-fail 'STLBIN="$0"' 'STLBIN="$PREFIX/bin/$PROGCMD"'
        ${old.postInstall}'';
  }))
];
```
