From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.8 -> 2.14.3
Date: Wed, 14 May 2025 18:52:01 +0000
Message-ID: <396195.c2881213755@nixpkgs.nixlore.dev>
In-Reply-To: <396195@nixpkgs.nixlore.dev>
References: <396195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881213755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> pkgs/test/buildFHSEnv/default.nix
> 83:      (getSharedObjectFromDebian "libxml2.so.2.9.14" (fetchurl {
> ```

This is refering to a Debian package, no need to do anything.

> ```
> pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
> 45:    (lib.getLib libxml2) # libxml2.so.2
> ```

If I comment out the line, `vscode-extensions.ms-dotnettools.csdevkit` will fail to build so it probably will not work with the new version:

```
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/vjbxkh0xs0vmwmay3flqdhrfjh8zcsx8-vscode-extension-ms-dotnettools-csdevkit-1.18.25/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-code-coverage/platforms/linux-x64/node_modules/@microsoft/coverage-services.linux-x64/ubuntu/x64/libInstrumentationEngine.so
```

The comment should be updated and `vscode-extensions.ms-dotnettools.csdevkit` needs to be bumped (if there is a newer version compatible with `libxml2.so.16`), or marked as broken. cc @GGG-KILLER

> ```
> pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch
> 161:+            libxml2.so.2 => @nixStoreDir@/72mxkk74cv266snkjpz1kwl1i2rg8rpc-libxml2-2.9.8/lib/libxml2.so.2 (0x00007f0ee119c000)
> ```

This is just a test, no need to change it.
