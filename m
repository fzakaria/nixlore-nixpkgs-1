From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Sun, 15 Jun 2025 12:49:49 +0000
Message-ID: <402741.c2973792908@nixpkgs.nixlore.dev>
In-Reply-To: <402741@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#issuecomment-2973792908
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only thing not working so far is the Calamares installer not starting up. I can apply a temporary fix or wait for #416896 to be merged. The temporary fix being adding the following to the ISO's config:
```nix
{
  systemd.user.extraConfig = ''DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:$PATH"'';
}
```
