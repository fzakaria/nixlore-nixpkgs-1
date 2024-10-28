From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages.webtorrent-cli
Date: Mon, 28 Oct 2024 12:37:14 +0000
Message-ID: <321300.c2441473203@nixpkgs.nixlore.dev>
In-Reply-To: <321300@nixpkgs.nixlore.dev>
References: <321300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321300#issuecomment-2441473203
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have same issue on 24.11pre

`nix-shell -p nodePackages_latest.webtorrent-cli`
or 
`nix-shell -p nodePackages.webtorrent-cli`

```
npm warn config production Use `--omit=dev` instead.
\|npm error code 1
|npm error path /nix/store/gx0gwk3lj11pkz5wa4hmpmygbqda0vlp-webtorrent-cli-5.1.2/lib/node_modules/webtorrent-cli/node_modules/node-datachannel
|npm error command failed
|npm error command sh -c prebuild-install -r napi || (npm install --ignore-scripts --production=false && npm run _prebuild)
|npm error prebuild-install warn install getaddrinfo EAI_AGAIN github.com
npm error npm warn config production Use `--omit=dev` instead.
npm error npm error code ENOTCACHED
npm error npm error request to https://registry.npmjs.org/prebuild-install failed: cache mode is 'only-if-cached' but no cached response is available.
npm error npm error A complete log of this run can be found in: /build/.npm/_logs/2024-10-28T12_35_06_718Z-debug-0.log
|npm error A complete log of this run can be found in: /build/.npm/_logs/2024-10-28T12_35_06_480Z-debug-0.log
|
error: builder for '/nix/store/m7wgk9mr9xvdz596i2xpbabhxj1y4xq6-webtorrent-cli-5.1.2.drv' failed with exit code 1;
       last 25 log lines:
       > Adding metadata fields to: node_modules/webtorrent/node_modules/magnet-uri/package.json
       > Adding metadata fields to: node_modules/webtorrent/node_modules/ms/package.json
       > Adding metadata fields to: node_modules/webtorrent/node_modules/parse-torrent/package.json
       > Adding metadata fields to: node_modules/which/package.json
       > Adding metadata fields to: node_modules/winreg/package.json
       > Adding metadata fields to: node_modules/wrap-ansi/package.json
       > Adding metadata fields to: node_modules/wrappy/package.json
       > Adding metadata fields to: node_modules/ws/package.json
       > Adding metadata fields to: node_modules/xml2js/package.json
       > Adding metadata fields to: node_modules/xmlbuilder/package.json
       > Adding metadata fields to: node_modules/y18n/package.json
       > Adding metadata fields to: node_modules/yargs/package.json
       > Adding metadata fields to: node_modules/yargs-parser/package.json
       > npm warn config production Use `--omit=dev` instead.
       > \|npm error code 1
       > |npm error path /nix/store/gx0gwk3lj11pkz5wa4hmpmygbqda0vlp-webtorrent-cli-5.1.2/lib/node_modules/webtorrent-cli/node_modules/node-datachannel
       > |npm error command failed
       > |npm error command sh -c prebuild-install -r napi || (npm install --ignore-scripts --production=false && npm run _prebuild)
       > |npm error prebuild-install warn install getaddrinfo EAI_AGAIN github.com
       > npm error npm warn config production Use `--omit=dev` instead.
       > npm error npm error code ENOTCACHED
       > npm error npm error request to https://registry.npmjs.org/prebuild-install failed: cache mode is 'only-if-cached' but no cached response is available.
       > npm error npm error A complete log of this run can be found in: /build/.npm/_logs/2024-10-28T12_35_06_718Z-debug-0.log
       > |npm error A complete log of this run can be found in: /build/.npm/_logs/2024-10-28T12_35_06_480Z-debug-0.log
       > |
       For full logs, run 'nix log /nix/store/m7wgk9mr9xvdz596i2xpbabhxj1y4xq6-webtorrent-cli-5.1.2.drv'.
```

nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11pre696981.18536bf04cd7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
