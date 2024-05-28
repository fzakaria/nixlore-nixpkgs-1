From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: add `security.pam.package` option
Date: Tue, 28 May 2024 00:51:08 +0000
Message-ID: <314791.rc1616459417@nixpkgs.nixlore.dev>
In-Reply-To: <314791.rc1616428630@nixpkgs.nixlore.dev>
References: <314791@nixpkgs.nixlore.dev> <314791.rc1616428630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314791#discussion_r1616459417
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1546,9 +1549,9 @@ in
> [...]
>          (attrNames config.security.pam.services) +
>        ''
> -      mr ${getLib pkgs.pam}/lib/security/pam_filter/*,
> -      mr ${getLib pkgs.pam}/lib/security/pam_*.so,
> -      r ${getLib pkgs.pam}/lib/security/,
> +      mr ${getLib package}/lib/security/pam_filter/*,
> +      mr ${getLib package}/lib/security/pam_*.so,
> +      r ${getLib package}/lib/security/,

i've deleted this code and added a **warning** to the below codepath whenever we encounter non-absolute paths.

i can do an assertion right here if you're confident, but since i'm not versed in apparmor setups my inclination is to instead show a warning, and  open a "(NOT FOR MERGE)" PR immediately after this one to upgrade that to an assertion. this allows users at least a couple weeks to fix any broken configs/provide feedback before we fail eval for anyone.
