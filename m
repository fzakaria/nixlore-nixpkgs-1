From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: fix updater with filling pname and version
Date: Tue, 15 Apr 2025 10:05:19 +0000
Message-ID: <395998.c2804522855@nixpkgs.nixlore.dev>
In-Reply-To: <395998@nixpkgs.nixlore.dev>
References: <395998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395998#issuecomment-2804522855
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So @kachick name should be `${pname}-${version}.wasm`, the wasm extension is required. if we provide `pname` and `version` the `name` will be set as `${pname}-${version}` without the .wasm extension.

So now we need to append `@<sha256sum>` of the plugin file in the file path, dprint requires it. made that change in a follow up pr #398815

Edit: doing `/nix/store/...-${pname}-${version}/plugin.wasm` instead
