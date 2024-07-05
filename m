From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: add service
Date: Fri, 05 Jul 2024 09:37:03 +0000
Message-ID: <318188.c2210546157@nixpkgs.nixlore.dev>
In-Reply-To: <318188@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188#issuecomment-2210546157
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik Sorry for the delay. Yes, I was still working on this. As per your idea to use `StateDirectory` I played around a lot to have a nice way to either allow the data dir to be stored in `/var/lib` (and thus use `StateDirectory`) *or* have it outside `/var/lib` (but then *not* use `StateDirectory`). Unfortunately, I haven't come up with a nice solution and now I have removed the possibility to choose the data dir location all together. (I had issues with permissions, and also had to look into workarounds like [this](https://github.com/NixOS/nixpkgs/blob/932390c76b7e0d44656a648fe336a706f659cd42/nixos/modules/services/continuous-integration/jenkins/default.nix#L239)).

I also wanted to have a mean to provide jetty args (say, change the port). Providing `-D...` as java opts doesn't work (IMHO). I have tried out several things, but here again, I am not satisfied and, at least for now, opted for not doing anything. For reference, this is how I changed the port on a (prod) server:

```nix
  geoserverWithExtensions = ...;
  geoserver = geoserverWithExtensions.overrideAttrs (finalAttrs: previousAttrs:
    let
      previousPostInstall = if builtins.hasAttr "postInstall" previousAttrs then previousAttrs.postInstall else "";
    in {
      postInstall = previousPostInstall + ''
        sed -i "s/jetty.http.port=8080/jetty.http.port=12345/" $out/share/geoserver/start.ini
        '';
    }
  );
```

This is not nice which is why I wanted to provide a better means when implementing `services.geoserver`. However, as I said, I haven't been able to find a good way.

Thus ... I just pushed my current version. It is now very bare bones and I'm not sure whether this is sufficient to justify a new `service`. I'm happy to further work on this but would need further guidance.
