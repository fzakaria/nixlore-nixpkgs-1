From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tandoor-recipes: Dynamic URLs don't include `SCRIPT_NAME`
Date: Thu, 12 Sep 2024 11:01:06 +0000
Message-ID: <341361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341361
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Moving https://github.com/TandoorRecipes/recipes/issues/3300 here since it won't be fixed upstream.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install tandoor-recipes with `extraConfig.SCRIPT_NAME` set to a non-empty string and `extraConfig.STATIC_URL = "${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME}/static/"`
2. [Configure Tandoor](https://docs.tandoor.dev/install/manual/)
3. Log into the local Tandoor web site
4. Click the "+ Create" link in the middle of the page
5. The browser goes to `/new/recipe/` on the current server

### Expected behavior

The browser should go to '${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME}/new/recipe/` instead (after substituting the actual value of the script name).

### Screenshots

![Untitled](https://github.com/user-attachments/assets/f56d6cae-8ff9-43fe-8dd9-03a9f341c743)

### Notify maintainers

@ambroisie

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.49, NixOS, 24.11 (Vicuna), 24.11pre677397.574d1eac1c20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341361
