From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Tue, 31 Dec 2024 03:59:22 +0000
Message-ID: <369415.c2566112144@nixpkgs.nixlore.dev>
In-Reply-To: <369415@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#issuecomment-2566112144
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my understanding, dprint and the plugins have WASM schema versions. If there is a mismatch between them, dprint CLI does not run the plugin.

As far as I know, it occurs when `dprint < 0.47` and the plugin uses the crate `dprint-core >= 0.67`.
For example, when using an old dprint CLI and several latest plugins.

Use https://github.com/dprint/dprint/releases/download/0.46.3/dprint-x86_64-unknown-linux-gnu.zip

With dprint.json as below

 ```
 {
  "biome": {
  },
  "plugins": [
    "https://github.com/dprint/dprint-plugin-biome/releases/download/0.7.1/plugin.wasm"
  ]
}
```
Then
```
> ./dprint check
Error resolving plugin https://github.com/dprint/dprint-plugin-biome/releases/download/0.7.1/plugin.wasm: Invalid schema version: 4 -- Expected: 3. Upgrade your dprint CLI (/tmp/tmp.0KZQ0xdk2Y/dprint).
```
As far as I know, the latest dprint CLI version 0.48.0 supports old schema versions. However, I think it is not a guaranteed specification.

## How to keep the compatibility

A version is listed at https://github.com/dprint/plugins/blob/cc8cd4c35bb0685b0a599b8d3c30923e8f41b0a0/info.json#L2-L3, but it does not mean the JSON result always points correct schema versions.

So I suggest it. Adding a test that includes all packaged plugins in the `dprint.json` enhances the stability of the dprint package in combination with dprint-plugins.
Ideal state is one where an update-script updates the dprint and the plugins together, but I don't know how to realize it in nixpkgs.
