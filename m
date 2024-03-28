From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.18.0 -> 1.18.1
Date: Thu, 28 Mar 2024 09:57:49 +0000
Message-ID: <298608.c2024812984@nixpkgs.nixlore.dev>
In-Reply-To: <298608@nixpkgs.nixlore.dev>
References: <298608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298608#issuecomment-2024812984
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for me, `starship` builds without any issues:

Result of `nixpkgs-review pr 298608` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- starship

However, `nixosTests.starship` encounters the following error:
```
Traceback (most recent call last):
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/__init__.py", line 126, in main
    driver.run_tests()
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 163, in run_tests
    self.test_script()
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/driver.py", line 155, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 6, in <module>
  File "/nix/store/k6yj2za3m4zg5mmviq23h0ir7y604fp6-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 611, in succeed
    raise Exception(f"command `{command}` failed (exit code {status})")
Exception: command `expect-zsh` failed (exit code 1)
```
