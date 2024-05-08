From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: fix installing extensions externally
Date: Wed, 08 May 2024 07:44:57 +0000
Message-ID: <309672.r2044895059@nixpkgs.nixlore.dev>
In-Reply-To: <309672@nixpkgs.nixlore.dev>
References: <309672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309672#pullrequestreview-2044895059
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

I tested that installing the mutable extension works with

```
nixpkgs on  azure-cli-add-pip [$] 
❯ nix build --impure --expr 'with (import ./. {}); azure-cli.override { withImmutableConfig = false; }'

nixpkgs on  azure-cli-add-pip [$] 
❯ ./result/bin/az extension list
[]

nixpkgs on  azure-cli-add-pip [$] 
❯ ./result/bin/az extension add --name ssh
Default enabled including preview versions for extension installation now. Disabled in May 2024. Use '--allow-preview true' to enable it specifically if needed. Use '--allow-preview false' to install stable version only. 
 - Installing ..
nixpkgs on  azure-cli-add-pip [$] took 5s 
❯ ./result/bin/az extension list
[
  {
    "experimental": false,
    "extensionType": "whl",
    "name": "ssh",
    "path": "/home/katexochen/.azure/cliextensions/ssh",
    "preview": false,
    "version": "2.0.3"
  }
]
```

And afterwards confirmed the immutable version still does the expected with

```
nixpkgs on  azure-cli-add-pip [$] 
❯ nix build --impure --expr 'with (import ./. {}); azure-cli.withExtensions [ azure-cli.extensions.aks-preview ]'

nixpkgs on  azure-cli-add-pip [$] 
❯ ./result/bin/az extension list
[
  {
    "experimental": false,
    "extensionType": "whl",
    "name": "aks-preview",
    "path": "/nix/store/ymggggqr6hckb6rycb4xjc4gvx99v071-azure-cli-extensions/aks-preview",
    "preview": true,
    "version": "1.0.0b5"
  }
]
```

Reviewed-by: katexochen <katexochen@users.noreply.github.com>
