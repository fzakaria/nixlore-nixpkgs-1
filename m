From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Tue, 26 Mar 2024 19:02:58 +0000
Message-ID: <296679.c2021254261@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2021254261
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhankas I just had my first nixos module merged today, so I know your pain.

Seems like another issue:

```
       error: attribute 'Exe' missing

       at /nix/store/kg9gr6wqplcfx3530d5psfqnzfzzss00-source/nixos/modules/services/web-apps/ocis.nix:114:26:

          113|           Type = "simple";
          114|           ExecStart = "${lib.Exe cfg.package} server";
             |                          ^
          115|           WorkingDirectory = cfg.stateDir;
```

I really recommend making a nixos test for the module, it really speeds up development and it is better for nixpkgs overall for modules to have tests.

Just find a test in `nixos/tests` and copy it to `ocis.nix` and edit it down.. it should be a pretty simple test. Look at `nixos/tests/zammad.nix` for example. You just give a minimal config with your module, then write a simple script that waits for the systemd service to start, then `curl | grep ` to make sure it's running. (don't forget to add it to the big list in `nixos/tests/all-tests.nix`)
