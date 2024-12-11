From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 11 Dec 2024 18:00:38 +0000
Message-ID: <287923.c2536715799@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2536715799
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what I atm believe to be the ideal would be the applying a diff over the existing ( remaining mutable file ) approach but don't yet know how to approach this in a reliable way

I don't see how that could be accomplished in a reliable way without a full codec for the qbittorrent config that specified serialization and merging rules (which is very likely infeasible). Just being able to generate the custom INI format is already an accomplishment!

The only realistic options I see are fully mutable (just let qbittorrent create its stuff under `--profile` and never touch it) or fully immutable (mount a Nix store path as the config file, forcing it to be read-only). Personally, I would like to just have it mutable so I can quickly change settings in the UI, but more dedicated users might want to painstakingly translate their existing config to Nix.

---

I would also appreciate including an automatic nginx virtual host option based on other services. As a start, you could add this to the config:
```nix
nginx = mkOption {
  type = types.submodule {
    options = {
      enable = mkEnableOption "the nginx reverse proxy virtual host";
      hostname = mkOption {
        description = ''
          The hostname for the nginx virtual host.
        '';
        example = "qbittorrent.example.com";
        type = types.str;
      };
    };
  };
  description = "nginx config TODO";
  default = { };
};
```

and this to the result:
```nix
services.nginx = mkIf cfg.nginx.enable {
  enable = true;
  virtualHosts.${cfg.nginx.hostname} = {
    locations."/" = {
      proxyPass = "http://localhost:${toString cfg.webuiPort}/";
    };
  };
};
```

In this case I also don't want the web UI port to be opened in the firewall, but the torrenting port (if specified) _should_ be, so having separate options there would be nice.

---

Should we even allow specifying an absolute state path instead of the SystemD default of `/var/lib/` [here](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=)? It's recommended to do this over `tmpfiles.d`, and most other services don't both making this easily customizable (but power users can always override this!).

Just specify `StateDirectory = "qbittorrent";` and if the user opts-in to an immutable config you can still make a read-only symlink to the Nix store using `tmpfiles.d`.
