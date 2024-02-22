From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 22 Feb 2024 13:10:00 +0000
Message-ID: <281331.rc1499218299@nixpkgs.nixlore.dev>
In-Reply-To: <281331.rc1490160633@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.rc1490160633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1499218299
X-GitHub-Login: Radvendii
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

- `test` rather than `switch` because the VMs don't have bootloaders, so `switch` will fail.
- are you proposing we hold off on this until #266290 is merged, or that I should work on it myself, or that there's some other way we should factor it out in the meantime in this PR? I'm happy with any of them (except holding off indefinitely if it's not likely to be merged soon)
