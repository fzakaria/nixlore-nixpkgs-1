From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: easier build patching
Date: Sun, 19 Nov 2023 21:30:26 +0000
Message-ID: <268551.c1817983335@nixpkgs.nixlore.dev>
In-Reply-To: <268551@nixpkgs.nixlore.dev>
References: <268551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268551#issuecomment-1817983335
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen It just feels less ergonomic, given there is already a call to `applyPatches` inside. You can absolutely do this with the current code but it will look something akin to

```
  services.mastodon.package = pkgs.callPackage "${pkgs.path}/pkgs/servers/mastodon" (
    let
      oldSrc = pkgs.callPackage "${pkgs.path}/pkgs/servers/mastodon/source.nix" { };
    in
    {
      # patches = [ ./charlimit.patch ];
      srcOverride = (pkgs.applyPatches {
        src = oldSrc;
        patches = [ ];
      } // { inherit (oldSrc) version yarnHash; });
    }
  );
```
