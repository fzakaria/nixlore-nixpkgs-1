From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 08:03:36 +0000
Message-ID: <336983.rc1743262152@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1742310032@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1742310032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1743262152
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +      system.image.version = imageVersion;
> +
> +      fileSystems = lib.mkForce { };
> +      virtualisation.fileSystems = lib.mkForce { };
> +
> +      # Provides 'veritysetup' to check if the verity-protected device
> +      # has been mapped correctly.
> +      environment.systemPackages = with pkgs; [ cryptsetup ];

It seems not to be included by default. Removing it yields:
```
vm-test-run-verity-root> Traceback (most recent call last):
vm-test-run-verity-root>   File "/nix/store/z6647y16dmr0qh1an9dgrs7q57as5kh7-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-verity-root>     sys.exit(main())
vm-test-run-verity-root>              ^^^^^^
vm-test-run-verity-root>   File "/nix/store/z6647y16dmr0qh1an9dgrs7q57as5kh7-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/__init__.py", line 146, in main
vm-test-run-verity-root>     driver.run_tests()
vm-test-run-verity-root>   File "/nix/store/z6647y16dmr0qh1an9dgrs7q57as5kh7-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 166, in run_tests
vm-test-run-verity-root>     self.test_script()
vm-test-run-verity-root>   File "/nix/store/z6647y16dmr0qh1an9dgrs7q57as5kh7-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/driver.py", line 158, in test_script
vm-test-run-verity-root>     exec(self.tests, symbols, None)
vm-test-run-verity-root>   File "<string>", line 27, in <module>
vm-test-run-verity-root>   File "/nix/store/z6647y16dmr0qh1an9dgrs7q57as5kh7-nixos-test-driver-1.1/lib/python3.12/site-packages/test_driver/machine.py", line 611, in succeed
vm-test-run-verity-root>     raise Exception(f"command `{command}` failed (exit code {status})")
vm-test-run-verity-root> Exception: command `veritysetup status root` failed (exit code 127)
```
