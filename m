From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: 1.10.1 -> 1.11.1
Date: Wed, 12 Jun 2024 16:23:50 +0000
Message-ID: <318854.r2113535852@nixpkgs.nixlore.dev>
In-Reply-To: <318854@nixpkgs.nixlore.dev>
References: <318854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318854#pullrequestreview-2113535852
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be wrong but could it be that we still need jellyfin-web to linked? Otherwise, were would the "external" jellyfin-web  jellyfin-media-player is looking for come from?

With 1.10.1, the patches make sure the external nixpkgs version of jellyfin-web gets bundled. That's 10.9.6 right now.

With 1.11.1 in an overlay I get `Web version: 10.9.3`. Same for `Build version` 

My overlay: 
```

    (final: prev: {
      jellyfin-media-player = prev.jellyfin-media-player.overrideAttrs (old: rec {
        pname = "jellyfin-media-player";
        version = "1.11.1";
        src = prev.fetchFromGitHub {
          # inherit pname version;
          owner = "jellyfin";
          repo = "jellyfin-media-player";
          rev = "v${version}";
          sha256 = "sha256-Jsn4kWQzUaQI9MpbsLJr6JSJk9ZSnMEcrebQ2DYegSU=";
        };
        patches = [
          # fix the location of the jellyfin-web path
          ./patches/disable-update-notifications.patch
        ];
        preConfigure = "";
      });
    })
```
