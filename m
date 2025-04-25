From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.45.3 -> 0.46.4
Date: Fri, 25 Apr 2025 11:32:32 +0000
Message-ID: <399709.c2830167354@nixpkgs.nixlore.dev>
In-Reply-To: <399709@nixpkgs.nixlore.dev>
References: <399709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399709#issuecomment-2830167354
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While waiting on the PR to be merged, we discussed with @autrimpo how to disable the Electron auto update checks, which are of course unwanted in Nix. I implemented the approach we agreed on in https://github.com/NixOS/nixpkgs/pull/399709/commits/387f7ec950a3d9171cc972708c15c401b538b796.

The approaches used in other nixpkgs packages are the following:
1. Patch away calling any and all calls to autoUpdater functions (like `autoUpdater.checkForUpdatesAndNotify()` and similar; e.g. [custom patches](https://github.com/NixOS/nixpkgs/blob/2ca17b66c13bc6182e1bffb50ff50c7144525578/pkgs/by-name/ca/caprine/001-disable-auto-update.patch)), or
2. Forcing autoUpdater library function `isUpdateAvailable()` to always return `false`. E.g.: https://github.com/NixOS/nixpkgs/blob/fd935ebc63978b5f77d089d70fdc4c0a17a30590/pkgs/by-name/to/todoist-electron/package.nix#L22
    This can be directly tested with
    ```nix
      postBuild = ''
        sed -i 's/async isUpdateAvailable.*/async isUpdateAvailable(updateInfo) { return false;/g' node_modules/electron-updater/out/AppUpdater.js
      '';
    ```

Since the approach 2 still allows the users to click update buttons manually, and still runs the auto update check timer unnecessarily, we went with the approach 1. Approach 1 not only disables the auto update check, but also automatically removes all update buttons from the Anytype UI so that the users cannot accidentally force the auto update manually.
