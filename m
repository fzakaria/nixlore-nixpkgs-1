From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No copy closure with --target-host and --use-remote-sudo
Date: Fri, 29 Mar 2024 13:45:20 +0000
Message-ID: <299996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299996
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a qemu vm exporting SSH on `localhost:2221`:
```
$ nixos-rebuild build --flake .#marlowe-vm; readlink result                                                                                                                                                                    
building the system configuration...                                                                                                                                                                                                                                   
warning: Git tree '/home/shlevy/src/iog/marlowe-deploy' is dirty                                                                                                                                                                                                       
/nix/store/hkq4x012c3yd5zs4h7f5ys1pkjn26njq-nixos-system-nixos-23.11.20240226.b7ee09c                                                                                                                                                                                  
                                                                                                                                                                                                                                                                       
$ NIX_SSHOPTS="-A -p 2221" nixos-rebuild switch --flake .#marlowe-vm --target-host localhost  --use-remote-sudo                                                                                                                
warning: Git tree '/home/shlevy/src/iog/marlowe-deploy' is dirty                                                                                                                                                                                                       
building the system configuration...                                                                                                                                                                                                                                   
warning: Git tree '/home/shlevy/src/iog/marlowe-deploy' is dirty                                                                                                                                                                                                       
copying 0 paths...                                                                                                                                                                                                                                                     
don't know how to build these paths:                                                                                                                                                                                                                                   
  /nix/store/hkq4x012c3yd5zs4h7f5ys1pkjn26njq-nixos-system-nixos-23.11.20240226.b7ee09c                                                                                                                                                                                
error: build of '/nix/store/hkq4x012c3yd5zs4h7f5ys1pkjn26njq-nixos-system-nixos-23.11.20240226.b7ee09c' failed
```

If I connect as `root@localhost -p 2221` `nixos-rebuild` succeeds.

### Metadata

Using `nixos-rebuild` from b7ee09cf5614b02d289cd86fcfa6f24d4e078c2a

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299996
