From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.openssh: Added SFTP testcase
Date: Thu, 22 May 2025 16:46:48 +0000
Message-ID: <389118.rc2102997913@nixpkgs.nixlore.dev>
In-Reply-To: <389118.rc2091178462@nixpkgs.nixlore.dev>
References: <389118@nixpkgs.nixlore.dev> <389118.rc2091178462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389118#discussion_r2102997913
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
> @@ -225,6 +225,38 @@ import ./make-test-python.nix (
> [...]
> +                X11Forwarding no
> +                PasswordAuthentication no
> +            '';
> +          };
> +
> +          users.groups = {
> +            sftponly = { };
> +          };

I can only remove the `settings` section as the `extraConfig` also exercises the chroot functionality.
