From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Wed, 09 Jul 2025 19:04:49 +0000
Message-ID: <423867.c3053705811@nixpkgs.nixlore.dev>
In-Reply-To: <423867@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#issuecomment-3053705811
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing instructions (let me know if there's a better way):
- Run `nix-build -A dawarich.tests.dawarich.driverInteractive`
- Start the tests with `./result/bin/nixos-test-driver`
- In the Python console, run `start_all()` to init the VM
- Then forward the port with `machine.forward_port(guest_port=3000, host_port=3000)`
- Finally, open port by running `machine.shell_interactive()` and then `nixos-firewall-tool open tcp 3000`

You can then access Dawarich at `http://localhost:3000`
