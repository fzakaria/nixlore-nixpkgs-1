From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(node-packages): verdaccio
Date: Fri, 05 Dec 2025 15:46:13 +0000
Message-ID: <398441.c3617444140@nixpkgs.nixlore.dev>
In-Reply-To: <398441@nixpkgs.nixlore.dev>
References: <398441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398441#issuecomment-3617444140
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there is an issue with how nix generates Yaml from the nix settings. In essence, nix's `builtins.toJSON`, which is used by `pkgs.format.yaml`, sort the keys. This is an issue for the `packages` key because Verdaccio expects the order to matter. I filed a bug to get an order preserving toJSON builtin function https://github.com/NixOS/nix/issues/14718. But until then, what I settled with is settings the `packages` key as an array of `name` and `value` pair then post-processing the file in the `preStart` with:

```nix
systemd.tmpfiles.rules = [
  "d '/etc/verdaccio' 0750 ${cfg.user} ${cfg.group} - -"
];

environment.etc."verdaccio/${configFileName}.list".source = configFile;

systemd.services.verdaccio = {
  preStart = ''
    yq '
      .packages |= (map({ (.name): .value }) | add)
    ' "/etc/verdaccio/${configFileName}.list" \
    > "/etc/verdaccio/${configFileName}"
  '';
  path = [
    pkgs.yq
  ];
};
```
