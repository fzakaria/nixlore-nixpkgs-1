From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: print config file with line numbers to improve debugging
Date: Fri, 04 Jul 2025 21:59:21 +0000
Message-ID: <411578.r2988386158@nixpkgs.nixlore.dev>
In-Reply-To: <411578@nixpkgs.nixlore.dev>
References: <411578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411578#pullrequestreview-2988386158
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That's looking quite good to me! Thanks! :)

JFTR, only tested/validated it ny putting the following in a config.

```nix
  environment.etc."bird/bird.conf".source = lib.mkForce (let
    cfg = config.services.bird;
  in pkgs.writeTextFile {
    name = "bird";
    text = cfg.config;
    derivationArgs.nativeBuildInputs = lib.optional cfg.checkConfig cfg.package;
    checkPhase = lib.optionalString cfg.checkConfig ''
      ln -s $out bird.conf
      ${cfg.preCheckConfig}
      bird -d -p -c bird.conf || { exit=$?; cat -n bird.conf; exit $exit; }
    '';
  });
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
