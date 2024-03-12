From: "nabcos" <nabcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix executing any of the management clis
Date: Tue, 12 Mar 2024 16:21:20 +0000
Message-ID: <283501.c1992057796@nixpkgs.nixlore.dev>
In-Reply-To: <283501@nixpkgs.nixlore.dev>
References: <283501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283501#issuecomment-1992057796
X-GitHub-Login: nabcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had no output from manage_users as well. I did not try this patch, but I think you need to provide the config file as env variable for the scripts, as the systemd service sets `Environment=CMD_CONFIG_FILE=/run/hedgedoc/config.json`, and that variable also needs to be present for the CLI.

For now, I worked around the issue by creating a wrapper script (needs root to execute to be able to read the config file):
```
    environment.systemPackages = [
      (
      pkgs.writeShellScriptBin "hedgedoc-manage_users" ''
        CMD_CONFIG_FILE=/run/hedgedoc/config.json NODE_ENV=production ${pkgs.nodejs_21}/bin/node ${pkgs.hedgedoc}/bin/manage_users "$@"
      ''
      )
    ];
```

With that wrapper script, I get output and was able to add users.
