From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.openssh: Added SFTP testcase
Date: Thu, 15 May 2025 13:28:44 +0000
Message-ID: <389118.rc2091178462@nixpkgs.nixlore.dev>
In-Reply-To: <389118.patch.56ec3cd1cb51@nixpkgs.nixlore.dev>
References: <389118@nixpkgs.nixlore.dev> <389118.patch.56ec3cd1cb51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389118#discussion_r2091178462
X-GitHub-Login: tomfitzhenry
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

I like the idea of a test covering sftp behaviour. I see [`services.openssh.allowSFTP`](https://search.nixos.org/options?channel=unstable&show=services.openssh.allowSFTP&from=0&size=50&sort=relevance&type=packages&query=allowsftp) is enabled by default, so maybe for the sake of test maintainability/simplicity, the test setup could rely on that, rather than on defining things like `services.openssh.settings.Subsystem` directly in the test?

Concretely, I'm suggesting not having the highlighted lines.
