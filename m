From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wlock: init
Date: Sun, 16 Mar 2025 10:57:54 +0000
Message-ID: <390070.c2727331637@nixpkgs.nixlore.dev>
In-Reply-To: <390070@nixpkgs.nixlore.dev>
References: <390070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390070#issuecomment-2727331637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/6q5l98h0y5a1iw5rdisra8wqysnqy4gi-lazy-options.json.drv' failed with exit code 1;
       last 25 log lines:
       >              |         ^
       >           605|           (n: concatLists)
       >
       >        … while calling anonymous lambda
       >          at /nix/store/abiq2pdbh2mspfy7br1svdslrg0gs58n-lib/modules.nix:607:14:
       >           606|           (map
       >           607|             (module: let subtree = module.options; in
       >              |              ^
       >           608|               if !(isAttrs subtree) then
       >
       >        … while calling the 'throw' builtin
       >          at /nix/store/abiq2pdbh2mspfy7br1svdslrg0gs58n-lib/modules.nix:609:17:
       >           608|               if !(isAttrs subtree) then
       >           609|                 throw ''
       >              |                 ^
       >           610|                   An option declaration for `${concatStringsSep "." prefix}' has type
       >
       >        error: An option declaration for `services.wlock.package' has type
       >        `lambda' rather than an attribute set.
       >        Did you mean to define this outside of `options'?
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
       >
       > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
       > 
       For full logs, run 'nix log /nix/store/6q5l98h0y5a1iw5rdisra8wqysnqy4gi-lazy-options.json.drv'.
error: 1 dependencies of derivation '/nix/store/h8wy3jv2vfpdppjlf7bw41jg2k82i5k3-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vr36xsch8kx6qx5adpada27sgnmypbmj-nixos-configuration-reference-manpage.drv' failed to build
```
