From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Add "Ignore Patterns" option to Syncthing folders
Date: Sat, 18 Nov 2023 11:23:53 +0000
Message-ID: <268282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268282
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One of my major gripes with Syncthing is that Ignore Patterns for folders are not synchronized between hosts, so I have to remember to set them up again every time I add Syncthing to a new host.

As I'm migrating all my stuff over to NixOS config, I just realized that I can solve this problem forever! Unfortunately the "Ignore Patterns" option isn't implemented in the Syncthing options in NixOS (yet), but I think it would be simple to add. I'm picturing something like:

```nix
syncthing = {
  # ...
  dataDir = "/home/tomas/syncthing";

  settings = {
    folders = {
      dotfiles = {
        ignorePatterns = [
          "(?d)node_modules"
          "(?d)target"
          "(?d)build"
        ];
      };
    };
  };
};
```

This would just plop the ignore patterns, one per line, into the file `/home/tomas/syncthing/dotfiles/.stignore`.

Is there a specific reason this hasn't been implemented, or has it just not been done yet? If so, I might take a crack at this myself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268282
