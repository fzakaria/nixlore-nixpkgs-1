From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-profiles-daemon: Add assertion with auto-cpufreq
Date: Wed, 12 Jun 2024 08:34:37 +0000
Message-ID: <318342.r2112334770@nixpkgs.nixlore.dev>
In-Reply-To: <318342@nixpkgs.nixlore.dev>
References: <318342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318342#pullrequestreview-2112334770
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hey @stusmall, welcome!

> The one thing that was least clear to me was how to test this change. Most of what I saw in documentation revolved around build/testing packages and not configuration changes.

Testing those assertions is pretty ad-hoc for now. I personally use the VM tests. So, in this occurence, I first did a:

```sh
$ nix-build -A nixosTests.power-profiles-daemon
```

To make sure this do not break anything, and it didn't. Then, applied:

```diff
diff --git a/nixos/tests/power-profiles-daemon.nix b/nixos/tests/power-profiles-daemon.nix
index 8a54d8e8bab8..b003dd69f828 100644
--- a/nixos/tests/power-profiles-daemon.nix
+++ b/nixos/tests/power-profiles-daemon.nix
@@ -8,6 +8,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
   nodes.machine = { pkgs, ... }: {
     security.polkit.enable = true;
     services.power-profiles-daemon.enable = true;
+    services.auto-cpufreq.enable = true;
     environment.systemPackages = [ pkgs.glib pkgs.power-profiles-daemon ];
   };
```

Then, evaluating the test closure, you can see the assertion is correctly triggered:

```sh
[nix-shell:~/.cache/nixpkgs-review/pr-318342/nixpkgs]$ nix-build -A nixosTests.power-profiles-daemon
error:
       … while evaluating the attribute 'drvPath'

         at /home/ninjatrappeur/.cache/nixpkgs-review/pr-318342/nixpkgs/lib/customisation.nix:365:7:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - You have set services.power-profiles-daemon.enable = true;
       which conflicts with services.auto-cpufreq.enable = true;
```

You can read this manual section to learn more about these VM tests: https://nixos.org/manual/nixos/stable/#sec-nixos-tests

The rest looks good. Spot on first contribution, nice work, glad to have you here :)

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
