From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: combine imparative and declarative containers
Date: Thu, 18 Jan 2024 09:00:20 +0000
Message-ID: <281722.c1898060373@nixpkgs.nixlore.dev>
In-Reply-To: <281722@nixpkgs.nixlore.dev>
References: <281722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281722#issuecomment-1898060373
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I made this possible by slightly changing modules/virtualisation/nixos-container.nix

I changed the definition of the path option to
```

            path = mkOption {
              type = types.nullOr types.path;
              default = null;
              ...
```
and in the file created via environment.etc."/nixos-containers/<name>" I changed the first line to
```
              ${optionalString (cfg.path != null) "SYSTEM_PATH=${cfg.path}"}
```
and when I tried to update/start the container I simply created the directories manually that it complained about where non-existant. I suppose one could easily fix this as well...
