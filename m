From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.openssh: Added SFTP testcase
Date: Fri, 23 May 2025 07:58:37 +0000
Message-ID: <389118.rc2104040174@nixpkgs.nixlore.dev>
In-Reply-To: <389118.patch.56ec3cd1cb51@nixpkgs.nixlore.dev>
References: <389118@nixpkgs.nixlore.dev> <389118.patch.56ec3cd1cb51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389118#discussion_r2104040174
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
> @@ -225,6 +225,35 @@ import ./make-test-python.nix (
> [...]
> +            enable = true;
> +            extraConfig = ''
> +              Match Group sftponly
> +                ChrootDirectory /srv/sftp
> +                ForceCommand internal-sftp
> +                AllowTcpForwarding no
> +                X11Forwarding no
> +                PasswordAuthentication no

I think the test would pass if these lines were removed, in which case we should either:

a. remove the lines, for simplicity sake
b. update the test to exercise that functionality (e.g. try executing commands, or setting up port forwarding, and observing them both to fail)

I suggest (a), since the goal of the integration tests is to test how OpenSSH integrates with NixOS, not test OpenSSH itself, and this config doesn't exercise NixOS-related behaviour.
