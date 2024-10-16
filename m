From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/minimal: set fonts.enableDefaultPackages which was previously set by environment.noXLibs
Date: Wed, 16 Oct 2024 09:27:38 +0000
Message-ID: <341734.c2416239664@nixpkgs.nixlore.dev>
In-Reply-To: <341734@nixpkgs.nixlore.dev>
References: <341734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341734#issuecomment-2416239664
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes an error when `services.openssh.settings.X11Forwarding = true;`

```
       error: The option `programs.ssh.setXAuthLocation' has conflicting definition values:
       - In `/nix/store/xnjw9gmfmpppdj6bxpw6cfkspc3h6xwl-source/nixos/modules/profiles/minimal.nix': false
       - In `/nix/store/xnjw9gmfmpppdj6bxpw6cfkspc3h6xwl-source/nixos/modules/programs/ssh.nix': true
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
