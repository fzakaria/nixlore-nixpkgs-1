From: "JosephPelletier" <JosephPelletier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch error when disabling attachments on ntfy-sh service
Date: Mon, 25 Mar 2024 20:09:31 +0000
Message-ID: <299003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299003
X-GitHub-Login: JosephPelletier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`services.ntfy-sh.settings.attachment-cache-dir` cannot be made blank or Null without error, and thus attachments cannot be disabled on the instance (without activation errors) 

when option is empty this error is encountered whilst setting up tmpfiles
/etc/tmpfiles.d/00-nixos.conf:25: Path '0700' not absolute. 

due to this line:
https://github.com/NixOS/nixpkgs/blob/56528ee42526794d413d6f244648aaee4a7b56c0/nixos/modules/services/misc/ntfy-sh.nix#L89

### Steps To Reproduce
Steps to reproduce the behavior:
set `services.ntfy-sh.settings.attachment-cache-dir = "";`

### Expected behavior
switch can be performed without error

### Additional context
this value should be blank or null (equivalent an yaml) to disable attachments
https://docs.ntfy.sh/config/#config-options

### Notify maintainers
@happysalada @McSinyx 

### Metadata
```console
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.5541.56528ee42526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299003
