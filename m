From: "webframp" <webframp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodePackages_latest.cdktf-cli
Date: Sat, 09 Nov 2024 20:07:20 +0000
Message-ID: <354841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354841
X-GitHub-Login: webframp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build cdktf-cli

### Build log
Short version:

Short build error
```
error: builder for '/nix/store/0aabvkhsiahx78aaxw3sqxjhqg73hxyw-cdktf-cli-0.20.8.drv' failed with exit code 1;
       last 25 log lines:
       > npm error ../../../nan/nan_persistent_12_inl.h:12:40: note: 'class Nan::Persistent<v8::Function>' declared here
       > npm error    12 | template<typename T, typename M> class Persistent :
       > npm error       |                                        ^~~~~~~~~~
       > npm error ../src/unix/pty.cc: At global scope:
       > npm error /nix/store/737ndilqdjq5ki46ifs1b59iw541wz72-node-sources/src/node.h:1232:7: warning: cast between incompatible function types from 'void (*)(Nan::ADDON_REGISTER_FUNCTION_ARGS_TYPE)' {aka 'void (*)(v8::Local<v8::Object>)'} to 'node::addon_register_func' {aka 'void (*)(v8::Local<v8::Object>, v8::Local<v8::Value>, void*)'} [-Wcast-function-type]
       > npm error  1232 |       (node::addon_register_func) (regfunc),
  \
       > npm error       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > npm error /nix/store/737ndilqdjq5ki46ifs1b59iw541wz72-node-sources/src/node.h:1266:3: note: in expansion of macro 'NODE_MODULE_X'
       > npm error  1266 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
       > npm error       |   ^~~~~~~~~~~~~
       > npm error ../src/unix/pty.cc:734:1: note: in expansion of macro 'NODE_MODULE'
       > npm error   734 | NODE_MODULE(pty, init)
       > npm error       | ^~~~~~~~~~~
       > npm error make: *** [pty.target.mk:106: Release/obj.target/pty/src/unix/pty.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/bc1blqcb391vjj251had3dbrnq5rb7md-nodejs-23.1.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
       > npm error gyp ERR! System Linux 5.15.153.1-microsoft-standard-WSL2
       > npm error gyp ERR! command "/nix/store/bc1blqcb391vjj251had3dbrnq5rb7md-nodejs-23.1.0/bin/node" "/nix/store/bc1blqcb391vjj251had3dbrnq5rb7md-nodejs-23.1.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /nix/store/371yc8jzhafs2w3gqfhjsx00srcggr2i-cdktf-cli-0.20.8/lib/node_modules/cdktf-cli/node_modules/@cdktf/node-pty-prebuilt-multiarch
       > npm error gyp ERR! node -v v23.1.0
       > npm error gyp ERR! node-gyp -v v10.2.0
       > npm error gyp ERR! not ok
       > |npm error A complete log of this run can be found in: /build/.npm/_logs/2024-11-09T19_36_26_140Z-debug-0.log
       > |
       For full logs, run 'nix log /nix/store/0aabvkhsiahx78aaxw3sqxjhqg73hxyw-cdktf-cli-0.20.8.drv'.
```
Full log: https://gist.github.com/webframp/c3f9a8c1bc2c1764cedf256c746cdd08

### Additional context
Broken on latest, unclear how to debug

### Notify maintainers
No maintainers

### Metadata
```
these 5 paths will be fetched (0.68 MiB download, 9.98 MiB unpacked):
  /nix/store/a6nsbir3y5ni3wwkw933aqvcmyyywnnz-file-5.45
  /nix/store/ga0gqnv6qyzvg08jqw0pc2fkyzlv1qrv-gnu-config-2024-01-01
  /nix/store/21y3gqgm2a3w94m0wcrz1xxshks80z7p-gnumake-4.4.1
  /nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux
  /nix/store/n9iajmgf6z1rvwrdxy3fp8q9xa16j7x7-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/a6nsbir3y5ni3wwkw933aqvcmyyywnnz-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/ga0gqnv6qyzvg08jqw0pc2fkyzlv1qrv-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/21y3gqgm2a3w94m0wcrz1xxshks80z7p-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n9iajmgf6z1rvwrdxy3fp8q9xa16j7x7-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20241014.a3c0b3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/xnjw9gmfmpppdj6bxpw6cfkspc3h6xwl-source`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354841
