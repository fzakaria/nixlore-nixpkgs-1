From: "zefrof" <zefrof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-web: how to customize config.json?
Date: Fri, 19 Apr 2024 20:19:29 +0000
Message-ID: <286503.c2067231562@nixpkgs.nixlore.dev>
In-Reply-To: <286503@nixpkgs.nixlore.dev>
References: <286503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286503#issuecomment-2067231562
X-GitHub-Login: zefrof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided I'd like to override the output of the `jellyfin-web` package. In my head this requires copying/moving the `jellyfin-web` files outside of the nix store, and changing `jellyfin` to use this new location. I've tried overriding `installPhase` to mimic current behavior and also copy the files elsewhere, but have run into permission issues. Honestly this is outside my current understanding of nix packaging, so any help would be appreciated (Matrix channel wasn't much help unfortunately). 

Here's what I've tried thus far:

```
  jellyfin-web-injectable = pkgs.jellyfin-web.overrideAttrs (oldAttrs: {
    installPhase = ''
      runHook preInstall

      mkdir -p $out/share
      cp -a dist $out/share/jellyfin-web

      mkdir -p /var/lib/jellyfin-web # dies here due to permission issues
      cp $out/share/jellyfin-web /var/lib/jellyfin-web
      chown -R jellyfin:jellyfin /var/lib/jellyfin-web

      runHook postInstall
    '';
  });

  jellfin-injectable = pkgs.jellfin.overrideAttrs (oldAttrs: {
    preInstall = ''
      makeWrapperArgs+=(
        --add-flags "--ffmpeg ${ffmpeg}/bin/ffmpeg" # dies here since ${ffmpeg} can't be found
        --add-flags "--webdir /var/lib/jellyfin-web"
      )
    '';
  });
```
