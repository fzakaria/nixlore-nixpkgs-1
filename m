From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: use toml configFile
Date: Fri, 15 Dec 2023 10:48:00 +0000
Message-ID: <274418.c1857670242@nixpkgs.nixlore.dev>
In-Reply-To: <274418@nixpkgs.nixlore.dev>
References: <274418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274418#issuecomment-1857670242
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break existing frp configurations since all of the config options with underscores have been changed to use lower camel casing when using the new TOML/YAML/JSON config files.
eg. `server_addr` -> `serverAddr`, `server_port` -> `serverPort`

should I mention that somewhere?

edit: the configuration structure has also been changed a bit.
eg.: the config
```nix
services.frp.settings = {
  common = {
    server_addr = "x.x.x.x";
    server_port = 7000;
  };
};
```
will now look like
```nix
services.frp.settings = {
  serverAddr = "x.x.x.x";
  serverPort = 7000;
};
```
there are similar changes to how proxies are set up too (can be seen in nixos/tests/frp.nix)
