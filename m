From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Wed, 02 Oct 2024 13:00:23 +0000
Message-ID: <345913.c2388587438@nixpkgs.nixlore.dev>
In-Reply-To: <345913@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#issuecomment-2388587438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing the docs build was quite a bit more involved than I like it to be, especially of this nothing telling error:
```
lazy-options.json>        … from call site
lazy-options.json>          at /nix/store/n09xs0fxjvk13r3p0almbz6rmy2kl2w7-lib/modules.nix:490:7:
lazy-options.json>           489|       # shorthand syntax
lazy-options.json>           490|       throwIfNot (isAttrs m) "module ${file} (${key}) does not look like a module."
lazy-options.json>              |       ^
lazy-options.json>           491|       { _file = toString m._file or file;
lazy-options.json>        … while calling 'throwIfNot'
lazy-options.json>          at /nix/store/n09xs0fxjvk13r3p0almbz6rmy2kl2w7-lib/trivial.nix:859:22:
lazy-options.json>           858|   */
lazy-options.json>           859|   throwIfNot = cond: msg: if cond then x: x else throw msg;
lazy-options.json>              |                      ^
lazy-options.json>           860|
lazy-options.json>        error: module <unknown-file> (:anon-2) does not look like a module.
lazy-options.json> Cacheable portion of option doc build failed.
lazy-options.json> Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
lazy-options.json> Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
lazy-options.json>
error: builder for '/nix/store/cpsq5j49wgkh8dnfa6d4l7s52x0ny7hd-lazy-options.json.drv' failed with exit code 1
```
