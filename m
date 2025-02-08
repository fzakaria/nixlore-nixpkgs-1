From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Sat, 08 Feb 2025 15:06:47 +0000
Message-ID: <378937.c2645769839@nixpkgs.nixlore.dev>
In-Reply-To: <378937@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#issuecomment-2645769839
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to setting `npmRebuildFlags`, the `noBrokenSymlinks` check is quite strict, hence the broken symlinks in the package are now an error (#380227).

Hence you'll have to somehow correct or remove the following dangling symlinks:

```
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/vault-export-core
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/web-vault
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/vault
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/node
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/platform
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/key-management
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/importer
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/desktop-napi
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/desktop
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/common
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/components
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/browser
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/billing
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/auth
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/admin-console-common
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/admin-console
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/angular
$out/lib/node_modules/@bitwarden/clients/node_modules/@bitwarden/cli
$out/lib/node_modules/@bitwarden/clients/node_modules/.bin/bw
```
