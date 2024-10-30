From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-guest: allow the user to override the open-vm-tools package
Date: Wed, 30 Oct 2024 15:20:11 +0000
Message-ID: <347939.rc1822859611@nixpkgs.nixlore.dev>
In-Reply-To: <347939.rc1822743304@nixpkgs.nixlore.dev>
References: <347939@nixpkgs.nixlore.dev> <347939.rc1822743304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347939#discussion_r1822859611
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vmware-guest.nix b/nixos/tests/vmware-guest.nix
> @@ -0,0 +1,82 @@
> [...]
> +      headless.wait_for_unit("default.target")
> +      headless.succeed("[ $EXPECTED_VMWARE_TOOLS_PATH = $VMWARE_TOOLS_PATH ]")
> +
> +      full.wait_for_unit("default.target")
> +      full.succeed("[ $EXPECTED_VMWARE_TOOLS_PATH = $VMWARE_TOOLS_PATH ]")
> +
> +      custom.wait_for_unit("default.target")
> +      custom.succeed("[ $EXPECTED_VMWARE_TOOLS_PATH = $VMWARE_TOOLS_PATH ]")

> Also I think we are just testing the module system here.

Correct. I just wanted to make sure that my changes actually worked.
