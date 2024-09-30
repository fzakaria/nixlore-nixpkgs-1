From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.cyber-toolnix: add module
Date: Mon, 30 Sep 2024 10:02:16 +0000
Message-ID: <345300.rc1780793617@nixpkgs.nixlore.dev>
In-Reply-To: <345300.rc1780667958@nixpkgs.nixlore.dev>
References: <345300@nixpkgs.nixlore.dev> <345300.rc1780667958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345300#discussion_r1780793617
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/cyber-toolnix/default.nix b/nixos/modules/security/cyber-toolnix/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    forensic = import ./roles/forensic.nix { inherit pkgs; };
> +    malware = import ./roles/malware.nix { inherit pkgs; };
> +    mobile = import ./roles/mobile.nix { inherit pkgs; };
> +    network = import ./roles/network.nix { inherit pkgs; };
> +    osint = import ./roles/osint.nix { inherit pkgs; };
> +    red = import ./roles/red.nix { inherit pkgs; };
> +    student = import ./roles/student.nix { inherit pkgs; };
> +    web = import ./roles/web.nix { inherit pkgs; };

> Instead of roles we can set categories (i.e., nix-wireless, nix-networking, nix-recon, and so on).

Pardon, but what is the difference between roles and categories? I would think about smaller categories (to stick with the name), but then allow multiple categories, not just one.

Furthermore, it should be document what each category contains, as at the moment it just loads hundreds (!) of packages in your environment without really communicating what will be available. So the user will end up with lots of tools, but not known which or how to deal with them.

Btw, have you evaluated how much storage is necessary for the bigger categories?
