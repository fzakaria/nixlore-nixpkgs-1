From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pollaris: init at 1.2.3
Date: Sat, 10 Oct 2026 08:48:24 +0000
Message-ID: <572421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572421
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010084824.YxQXgZLfn1Yb36WbFvRpi-9qpGR_0PBkj1un1vYwg0A@z>

[Pollaris](https://framagit.org/pollaris/pollaris) is a polling tool to plan, organise and make decisions quickly, easily and without registration. It can be used to schedule meetings, similar to doodle.com. [Framadate](https://framadate.org/abc/en/) is a public instance of Pollaris.

https://github.com/user-attachments/assets/d3d41787-4329-4e11-aab9-d92b7d76aeac

A `shell.nix` file that runs a demonstration of this PR on a VM and makes it available on localhost:8080
```nix
{
  nixpkgs ? (fetchTarball "https://github.com/haansn08/nixpkgs/archive/refs/heads/pollaris-init.tar.gz"),
  port ? 8080,
}:
let
  pkgs = import nixpkgs { };

  vm =
    (import (nixpkgs + "/nixos") {
      configuration =
        { ... }:
        {
          imports = [ (nixpkgs + "/nixos/modules/virtualisation/qemu-vm.nix") ];

          services.pollaris = {
            enable = true;
            domain = "localhost";
            settings.APP_BASE_URL = "http://localhost:${toString port}";

            # demonstrate customisation: a slowly rainbow-shifting page with a banner and a tab emoji.
            customCss = pkgs.writeText "custom.css" ''
              body { animation: rainbow 8s linear infinite; }
              @keyframes rainbow { to { filter: hue-rotate(360deg); } }
            '';
            customJs = pkgs.writeText "custom.js" ''
              document.addEventListener("turbo:load", () => document.title = "🗳️ " + document.title.replace("🗳️ ", ""));
            '';
            customHomeTemplate = pkgs.writeText "custom.html.twig" ''
              {% extends "home/show.html.twig" %}
              {% block body %}
                <p style="text-align: center">🎉 Served by NixOS, with custom CSS, JS and home page!</p>
                {{ parent() }}
              {% endblock %}
            '';
          };

          virtualisation = {
            graphics = false;
            memorySize = 2048;
            diskImage = null; # keep the state in memory: fresh database on every start
            forwardPorts = [
              {
                from = "host";
                host.port = port;
                guest.port = 80;
              }
            ];
          };

          networking.firewall.allowedTCPPorts = [ 80 ];

          services.getty.autologinUser = "root";
          users.users.root.initialPassword = "root";
          system.stateVersion = "26.11";
        };
    }).config.system.build.vm;
in
pkgs.mkShell {
  packages = [
    (pkgs.writeShellScriptBin "pollaris-vm" ''
      echo "Pollaris: http://localhost:${toString port}  (quit the VM with Ctrl-A x)"
      echo "Create an admin in the VM: pollaris-console app:user:create"
      exec ${vm}/bin/run-nixos-vm
    '')
  ];
  shellHook = ''echo "Run \`pollaris-vm\` to start Pollaris on http://localhost:${toString port}"'';
}
```
Most of the code was generated using an LLM. I made significant efforts to understand and test and edit the LLM output, but this is my first attempt at a NixOS module, so I'm sure some things are not yet right.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572421
base-commit: 46a58736ca94cc6b0e6bfdab124992793ec8590f
