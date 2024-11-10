From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qpakman: init at unstable-2024-03-07
Date: Sun, 10 Nov 2024 20:33:10 +0000
Message-ID: <301876.c2466907976@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876#issuecomment-2466907976
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to hear that this has been impacting you. It would be relatively easy for someone to adopt this, but I personally don't think _I_ should as I am not a developer of Quake/Quake II mods and don't know a whole lot about qpakman.

If you would like to have this derivation as a part of your NixOS or nix-darwin configuration, it would not be too difficult to lift the derivation out of here and put it into your configuration for the time being. Just copy out the `package.nix` file, and then you should be able to `callPackage` on it, e.g.

```nix
{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.callPackage ./package.nix { })
  ];
}
```

It's also relatively easy to construct a Nix flake for qpakman that can be used with `nix profile install` or what have you.

Hopefully someone with subject matter experience will step up to be a maintainer so that it can be merged into Nixpkgs.
