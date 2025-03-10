From: "tmcl" <tmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Mon, 10 Mar 2025 10:11:31 +0000
Message-ID: <386878.c2710057712@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#issuecomment-2710057712
X-GitHub-Login: tmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approach to configuration currently used by vault is problematic. Openbao is designed to reload its configuration on the systemd reload. However, its configuration is specified as historical paths on the command line: 

```
ExecStart=/nix/store/abcdefghijklmnopqrstuvwxyz-openbao/bin/vault server -config /nix/store/zyxwvutsruqponmlkjihgfedcba-vault.hcl
```

When you update the config, you now get 

```
ExecStart=/nix/store/abcdefghijklmnopqrstuvwxyz-openbao/bin/vault server -config /nix/store/0123456789uqponmlkjihgfedcba-vault.hcl
```

but this is totally invisible to bao: all it knows is that it was started up with /nix/store/zyxwvutsruqponmlkjihgfedcba-vault.hcl, so it dutifully reloads the old configuration file.

I believe it should be using something like `environment.etc."openbao/bao.hcl" = { ... }` and then the command line would be of the form

```
ExecStart=/nix/store/abcdefghijklmnopqrstuvwxyz-openbao/bin/vault server -config /etc/openbao/bao.hcl
```

and when the reload signal is sent to bao, it should correctly reload the current configuration. However, I have not yet tested that; I am "just about to", but that probably means a day or so.
