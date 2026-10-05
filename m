From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Mon, 05 Oct 2026 10:24:30 +0000
Message-ID: <303078.c5992591722@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-5992591722
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having to recompile the dbus-broker (and apply a patch on top of that) wasn't a solution I particularly liked. I'd rather keep system updates as fast as possible, and since D-Bus is a fairly fundamental library, rebuilding it could potentially trigger rebuilds of quite a few dependent packages as well.

While working on enabling systemd-journal filters for systemd user units, I realized that these errors can probably be filtered directly with:

```nix
  systemd.services = {
    dbus-broker.serviceConfig.LogFilterPatterns = [
      "~^Ignoring duplicate name"
    ];
    "user@" = {  # this filters the log messages on the systemd --user instances... that's why the solution by abkein wasn't really working..
      overrideStrategy = "asDropin";
      serviceConfig.LogFilterPatterns = "~^Ignoring duplicate name";
    };
  };

```

Until https://github.com/NixOS/nixpkgs/pull/549241 gets resolved, I think this is a pretty reasonable "hack" to keep in our configurations. It avoids carrying a patched D-Bus build while still getting rid of the noisy log messages.
