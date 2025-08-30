From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Sat, 30 Aug 2025 02:13:30 +0000
Message-ID: <422792.c3238864258@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3238864258
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a wrapper so I can test without worrying about this PR which is getting dated.

```
{ pkgs, ... }:
let
  wrapped1password = pkgs.writeShellScriptBin "1password" ''
    #!/bin/sh
    exec ${pkgs._1password-gui}/bin/1password --ozone-platform-hint=auto "$@"
  '';
in
pkgs.symlinkJoin {
  name = "1password-gui-wrapped";
  paths = [ pkgs._1password-gui ];
  postBuild = ''
    # Replace the original 1password binary with our wrapper
    rm -f $out/bin/1password
    ln -s ${wrapped1password}/bin/1password $out/bin/1password
  '';
}
```

With this:

```
$ 1password --version
8.11.8
```

Everything I have tried with regards to copy and paste works so far.
