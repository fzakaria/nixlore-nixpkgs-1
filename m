From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Wed, 14 Feb 2024 22:51:02 +0000
Message-ID: <281331.rc1490160633@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1490160633
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/interactive.nix b/nixos/lib/testing/interactive.nix
> @@ -1,6 +1,97 @@
> [...]
> +          "--quiet"
> +          "--same-dir"
> +          "--service-type=exec"
> +          "--unit=nixos-rebuild-switch-to-configuration"
> +          "--wait"
> +          "''${configPaths[$machine]}/bin/switch-to-configuration"
> +          "test"
> +      )

- Why `test` instead of `switch`? Shouldn't a reboot of the VM boot the new config?
- This `systemd-run` invocation should not be duplicated, but be factored out. I've proposed `${toplevel}/bin/apply` in https://github.com/NixOS/nixpkgs/issues/266290
