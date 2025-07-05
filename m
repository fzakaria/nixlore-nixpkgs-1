From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: enable flakes when using nixos-generate-config --flake
Date: Sat, 05 Jul 2025 14:54:42 +0000
Message-ID: <422717.rc2187349545@nixpkgs.nixlore.dev>
In-Reply-To: <422717.patch.a06422c93131@nixpkgs.nixlore.dev>
References: <422717@nixpkgs.nixlore.dev> <422717.patch.a06422c93131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422717#discussion_r2187349545
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
> @@ -43,10 +43,20 @@
>          "grep 'services\\.desktopManager\\.gnome\\.enable = true;' /etc/nixos/configuration.nix"
>      )
>  
> +      # Ensure flakes are not enabled by default.
> +      machine.fail(

These lines are indented a few spaces too far to the right.

Looks like it was caught by running the tests:

```
nix-build -I nixpkgs=. -A nixosTests.nixos-generate-config
# ... a lot of output later ...
building '/nix/store/syfr9j3fwsy3bpn3d8dpv0kz810hcqlk-nixos-test-driver-nixos-generate-config.drv'...
Running type check (enable/disable: config.skipTypeCheck)
See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
testScriptWithTypes:81: error: unexpected indent  [syntax]
      machine.fail(
      ^
Found 1 error in 1 file (errors prevented further checking)
error: builder for '/nix/store/syfr9j3fwsy3bpn3d8dpv0kz810hcqlk-nixos-test-driver-nixos-generate-config.drv' failed with exit code 2;
       last 6 log lines:
       > Running type check (enable/disable: config.skipTypeCheck)
       > See https://nixos.org/manual/nixos/stable/#test-opt-skipTypeCheck
       > testScriptWithTypes:81: error: unexpected indent  [syntax]
       >       machine.fail(
       >       ^
       > Found 1 error in 1 file (errors prevented further checking)
       For full logs, run:
         nix-store -l /nix/store/syfr9j3fwsy3bpn3d8dpv0kz810hcqlk-nixos-test-driver-nixos-generate-config.drv
error: 1 dependencies of derivation '/nix/store/chsghrsjw3c72sfd2f6fsxs2cfv0ij3y-vm-test-run-nixos-generate-config.drv' failed to build
```
