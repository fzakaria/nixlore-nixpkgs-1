From: "paperdev-code" <paperdev-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cloudflared: move igress type from attrset to list of attrsets
Date: Mon, 15 Dec 2025 15:58:17 +0000
Message-ID: <417377.c3656398701@nixpkgs.nixlore.dev>
In-Reply-To: <417377@nixpkgs.nixlore.dev>
References: <417377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417377#issuecomment-3656398701
X-GitHub-Login: paperdev-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on this 👍, I'll be trying out your version for the time being.

edit: It works : )

To anyone who quickly needs this, you can grab the `new.nix` and import it, then add the following to your configuration to fix the name collision:

```nix
disabledModules = [
  "${self.inputs.nixpkgs}/nixos/modules/services/networking/cloudflared.nix"
];
```
