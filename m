From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: set wantedBy to printer.target if startWhenNeeded
Date: Mon, 02 Dec 2024 16:13:11 +0000
Message-ID: <358452.c2511983151@nixpkgs.nixlore.dev>
In-Reply-To: <358452@nixpkgs.nixlore.dev>
References: <358452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358452#issuecomment-2511983151
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're confused by how NixOS handles the installation of units. Specifically, the `[Install]` section of a unit is wholly ignored because units are never enabled using `systemctl enable`:
```nix
  wantedBy = mkOption {
    default = [];
    type = types.listOf unitNameType;
    description = ''
      Units that want (i.e. depend on) this unit. The default method for
      starting a unit by default at boot time is to set this option to
      `["multi-user.target"]` for system services. Likewise for user units
      (`systemd.user.<name>.*`) set it to `["default.target"]` to make a unit
      start by default when the user `<name>` logs on.

      This option creates a `.wants` symlink in the given target that exists
      statelessly without the need for running `systemctl enable`.
      The `[Install]` section described in {manpage}`systemd.unit(5)` however is
      not supported because it is a stateful process that does not fit well
      into the NixOS design.
    '';
  };
```
See also https://github.com/NixOS/nixpkgs/issues/81138
