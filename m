From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli uses wrong dependencies
Date: Mon, 16 Oct 2023 11:21:14 +0000
Message-ID: <261386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261386
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I hit the following bug https://github.com/Azure/azure-cli/issues/27598#issuecomment-1764108451 when using azure-cli from nixpkgs.
When I used azure-cli from master because it had the latest 2.53 version I was surprised to see the same traceback with
/nix/store/xxxxxx-azure-mgmt-authorization-3.0.0 as a store path when azure-mgmt-authorization is at version 4 https://github.com/NixOS/nixpkgs/blob/fb3723fe52894c49bd4b2fb92244a289d4124b1f/pkgs/development/python-modules/azure-mgmt-authorization/default.nix#L14 (and explicitly marked as such in the setup.py).
Turns out azure-mgmt-authorization is overriden with an old version here https://github.com/NixOS/nixpkgs/blob/fb3723fe52894c49bd4b2fb92244a289d4124b1f/pkgs/tools/admin/azure-cli/python-packages.nix#L310

What surprises me is that the python installer doesn't complain when the version is <4 ?
Removing the override fixed my issue.

 @akechishiro @jonringer @mwilsoncoding

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261386
