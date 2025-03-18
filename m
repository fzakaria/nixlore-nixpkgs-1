From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feat: support providing a secret file to frp service
Date: Tue, 18 Mar 2025 23:03:45 +0000
Message-ID: <391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391108
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Background:
services.frp sometimes require a secret token to be set in services.frp.settings."auth.token". Auth.token can either be a string, which is insecure, or a file, by using frps include directive which will read an external file.

Problem with using the frps include directive is; to read the file the frps'user needs permissions, which is difficult to provide because its a systemd dynamicuser.

Potential solution 1: use systemd loadcredentials, believes it provides the secret file to the dynamicUser
https://discourse.nixos.org/t/better-way-to-get-secrets-into-systemd-units/34173/9

potential solution 2: set the User in systemd service, then I assume we can create a matching user and therefore know which user to set as owner to the secret file

Relevant to: @zaldnoay

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391108
