From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.npm.npmrc` does not affect NPM
Date: Wed, 01 Nov 2023 02:12:05 +0000
Message-ID: <264712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264712
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. Set the following in `/etc/nixos/configuration.nix`:

   ```
   {
     programs.npm = {
       enable = true;
       npmrc = ''
         cache = ''${XDG_CACHE_HOME}/npm
         init-module = ''${XDG_CONFIG_HOME}/npm/config/npm-init.js
         prefix = ''${XDG_DATA_HOME}/npm
       '';
     };
   }
   ```
2. Rebuild
3. Verify that the resulting file looks correct:

   ```console
   ❯ cat /etc/npmrc
   prefix = ${XDG_DATA_HOME}/npm
   cache = ${XDG_CACHE_HOME}/npm
   init-module = ${XDG_CONFIG_HOME}/npm/config/npm-init.js
   ```
4. Verify that _NPM doesn't pick up any of these settings:_

   ```
   ❯ npm config get cache init-module prefix | sed "s/$USER/username/"
   cache=/home/username/.npm
   init-module=/home/username/.npm-init.js
   prefix=/nix/store/8w46c2hf7hclc5p3adyi85bm67gpikqf-nodejs-18.17.1
   ```

**Update:** Something else must be going on. I tried creating a [test](https://github.com/NixOS/nixpkgs/pull/264966), and **it passes.** So either something is preventing `npm` from seeing the configuration, or something is overriding the configuration. Investigating…

### Expected behavior

`npm config get cache init-module prefix | sed "s/$USER/username/"` should print the configuration set in `programs.npm.npmrc` and present in `/etc/npmrc`.

### Additional context

### Notify recent maintainers

@pennae @ncfavier @doronbehar 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.05 (Stoat), 23.05.4603.3e10c80821de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264712
