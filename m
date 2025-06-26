From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: keyboard compilation relies on the presence of `/bin/sh`
Date: Thu, 26 Jun 2025 08:47:46 +0000
Message-ID: <419829.c3007701758@nixpkgs.nixlore.dev>
In-Reply-To: <419829@nixpkgs.nixlore.dev>
References: <419829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419829#issuecomment-3007701758
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, if you want to get rid of `/usr`, you can do this:
```nix
environment.usrbinenv = null;
boot.binfmt.registrations.env =
  { interpreter = pkgs.writers.writeDash "env"
      ''
        args=$(head -n1 "$1" | cut -d' ' -f2-)
        env $args $@
      '';
    magicOrExtension = "#!/usr/bin/env";
  };
```
This is essentially reimplementing what the kernel interpreted does when it sees a `#!/usr/bin/env` shebang, but without required /usr/bin/env to actually exist.
