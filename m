From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Mon, 08 Jan 2024 20:54:43 +0000
Message-ID: <277620.c1881805668@nixpkgs.nixlore.dev>
In-Reply-To: <277620@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#issuecomment-1881805668
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth fixing the `nixos/modules/security/pam.nix:        assertion = config.security.pam.enableSSHAgentAuth -> config.services.openssh.authorizedKeysFiles != [];` as well? Otherwise my default `system` build issues a warning as:

```
$ nix build --no-link -f nixos system --keep-going
trace: Obsolete option `security.pam.enableSSHAgentAuth' is used. It was renamed to `security.pam.sshAgentAuth.enable'.
```
