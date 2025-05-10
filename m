From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sat, 10 May 2025 10:32:57 +0000
Message-ID: <361571.c2868730261@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2868730261
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad you've gotten a bit further - to be honest I've no idea why the setup script is asking for a password. There shouldn't be a `sudo` in there, it should all just work since it runs as the pihole user.

Could you try getting a trace by adding something equivalent to this?
```nix
  systemd.services.pihole-ftl-setup = {
    script = lib.mkForce ''
      set -x
      ${import "${nixpkgs-patched}/nixos/modules/services/networking/pihole-ftl-setup-script.nix" {
          inherit
            config
            lib
            pkgs
            ;

          cfg = config.services.pihole-ftl;
      }}
    '';
  };
```

I'll look into the `ip` command missing thing, I'm also not sure why or where FTL is trying to run that.

And finally, the pihole-web service no longer exists. In v6, the FTL process itself is the webserver.
