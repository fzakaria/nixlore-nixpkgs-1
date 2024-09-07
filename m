From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avoid storing secret API keys in nix store in oink module
Date: Sat, 07 Sep 2024 20:51:46 +0000
Message-ID: <340376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340376
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There doesn't currently seem to be a way to set a secret API key in the `oink` module without adding it to the nix store, where it will be world-readable. Would it be possible to add an option to set the config file directly, which can then be managed by e.g. `sops.nix`. Alternatively, there could be a `secretApiKeyFile` (and maybe `apiKeyFile`) option which would allow reading those options from a file, but I am not sure how best to pass those on to Oink! Usually, you would add them to the environment of the service, but I am not sure that Oink! supports reading these values from the environment?

Pinging module author @jtbx

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340376
