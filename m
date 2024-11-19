From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: init at 2.0.0-beta.6
Date: Tue, 19 Nov 2024 22:59:37 +0000
Message-ID: <342893.c2486921676@nixpkgs.nixlore.dev>
In-Reply-To: <342893@nixpkgs.nixlore.dev>
References: <342893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342893#issuecomment-2486921676
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt 

> I'm not sure if I can just drop in the Mjölnir module and test it or not

Using this package directly with the mjolnir module isn't quite drop-in because the mjolnir module doesn't have a `package` option. Just setting `mjolnir = draupnir` in an overlay doesn't work because there are a few places that the mjolnir module hardcodes things that changed:

 - `${pkgs.mjolnir}/bin/mjolnir` path
 - `--mjolnir-config` option
 - the default config path at `${pkgs.mjolnir}/libexec/mjolnir/deps/mjolnir/config/default.yaml`
 
The mjolnir default config is compatible with draupnir, so we ended up just doing

```nix
systemd.services.mjolnir.serviceConfig.ExecStart = lib.mkForce ''${pkgs.draupnir}/bin/draupnir --draupnir-config ./config/default.yaml'';
```

With this hack, we're running the package on @scd31's infrastructure. It appears to be working so far. Will see if anything breaks and come back with more details.
