From: "zakyum" <zakyum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Linux, x86_64] Deno crashes when using npm package (libstdc++.so.6: cannot open shared object file)
Date: Sat, 20 Jul 2024 14:04:53 +0000
Message-ID: <328668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328668
X-GitHub-Login: zakyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Deno 1.45.2 crashes saying that it can't find `libstdc++.so.6` when trying to use it with the npm:duckdb package.

Think that this is primarily caused by using Deno with an npm library which uses a binary, the DuckDB binary to be precise. The DuckDB binary probably depends on `libstdc++.so.6` and Deno can't find it because of Nix's isolating properties?

Works when installing Deno via their installer, i.e. without using Nix. Am not a Nix pro and don't know how to debug further, but would be willing to test more if provided instructions. Also I don't expect a fix, just wanted to mention this so that the problem is at least logged somewhere.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get Deno via Nix
2. Crete `nix-repro.ts` file:
```typescript
import { Database } from "npm:duckdb-async@1.0.0";

const db = await Database.create(":memory:");
```
3. Run file `deno run -A ./nix-repro.ts`
4. Get below error message
```console
$ deno run -A ./nix-repro.ts
error: Uncaught (in promise) TypeError: libstdc++.so.6: cannot open shared object file: No such file or directory
    at Object.Module._extensions..node (node:module:774:20)
    at Module.load (node:module:655:32)
    at Function.Module._load (node:module:523:12)
    at Module.require (node:module:674:19)
    at require (node:module:785:16)
    at Object.<anonymous> (file:///home/[project-name]/node_modules/.deno/duckdb@1.0.0/node_modules/duckdb/lib/duckdb-binding.js:4:15)
    at Object.<anonymous> (file:///home/[project-name]/node_modules/.deno/duckdb@1.0.0/node_modules/duckdb/lib/duckdb-binding.js:7:4)
    at Module._compile (node:module:730:34)
    at Object.Module._extensions..js (node:module:744:10)
    at Module.load (node:module:655:32)
```
### Expected behavior
Should not crash. Works when installing Deno via their installer, i.e. without using Nix.

### Additional context
Works on macOS.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/Users/myuser/.nix-defexpr/channels/nixpkgs`
```
### Notify maintainers
@06kellyjac

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-41-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.5`
 - nixpkgs: `/nix/store/qq257kq159smq2ais6i5halvssmc0g83-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328668
