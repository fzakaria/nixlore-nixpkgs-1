From: "copernicuz" <copernicuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stash: require stash box api key with file instead of string
Date: Sun, 25 May 2025 08:49:33 +0000
Message-ID: <410738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410738
X-GitHub-Login: copernicuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current module when you setup Stash Box you supply an api key as a plain text string. 

This is not good for multiple reasons:
- your api key becomes world-readable in the nix store
- your api key is exposed in plaintext in a (public) repository

Currently, supplying the api key via a secrets management solution like sops-nix doesn't work.

```nix
{
  sops.secrets.apikey = {};

  services.stash.settings.stash_boxes = [
    {
      name = "StashDB"
      endpoint = # endpoint...
      apikey = builtins.readFile config.sops.secrets.apikey.path;
    }
  ];
}
```

Rebuilding returns: `error: access to absolute path '/run' is forbidden in pure evaluation mode (use '--impure' to override)`

My proposed solution is to also require supplying Stash Box' api key via a file just like `passwordFile`, `jwtSecretKeyFile` and `sessionStoreKeyFile`.

@DrakeTDL

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410738
