From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: add `security.pam.package` option
Date: Mon, 27 May 2024 23:16:39 +0000
Message-ID: <314791.rc1616428630@nixpkgs.nixlore.dev>
In-Reply-To: <314791.patch.7306423158ba@nixpkgs.nixlore.dev>
References: <314791@nixpkgs.nixlore.dev> <314791.patch.7306423158ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314791#discussion_r1616428630
X-GitHub-Login: Majiir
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

I think your change makes these rules unnecessary. The section below adds apparmor rules for any configured modules with absolute paths, which is now all of them. So, I think we could remove these modified rules, and then convert the absolute path filter below into an assertion requiring all `modulePath` to be absolute.
