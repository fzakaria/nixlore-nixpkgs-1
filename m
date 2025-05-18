From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sun, 18 May 2025 17:44:24 +0000
Message-ID: <363992.rc2094587105@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2094587105
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    # visible in there. why not?
> +    buildInputs = [
> +      vips
> +    ];
> +
> +    buildPhase = ''
> +      npm run surfer ci --brand release --display-version ${zenVersion}
> +      npm run import

```
       > The surfer issue tracker is located at: https://github.com/zen-browser/surfer/issues
       >   [FAIL] Apply release
       > [FAIL] Apply 2 branding patches
       >
       >    ERROR An error occurred while running command ["import"]:
       >
       >          Error: ENOENT: no such file or directory, scandir '/private/tmp/nix-build-firefox-zen-browser-src-patched-1.12.5b.drv-0/source/engine/browser/branding/unofficial'
       >
       >      • async walkDirectory (/private/tmp/nix-build-firefox-zen-browser-src-patched-1.12.5b.drv-0/source/node_modules/@zen-browser/surfer/dist/utils/fs.js:30:35)
       >     • async copyMozFiles (/private/tmp/nix-build-firefox-zen-browser-src-patched-1.12.5b.drv-0/source/node_modules/@zen-browser/surfer/dist/commands/patches/branding-patch.js:110:46)
       >      • async Object.apply (/private/tmp/nix-build-firefox-zen-browser-src-patched-1.12.5b.drv-0/source/node_modules/@zen-browser/surfer/dist/commands/patches/branding-patch.js:155:5)
       >       • async /private/tmp/nix-build-firefox-zen-browser-src-patched-1.12.5b.drv-0/source/node_modules/@zen-browser/surfer/dist/commands/patches/command.js:72:25
       >     • async TaskList.run (/private/tmp/nix-build-firefox-zen-browser-src-patched-1.12.5b.drv-0/source/node_modules/@zen-browser/surfer/dist/utils/task-list.js:67:32)
       >       • async TaskList.run (/private/tmp/nix-build-firefox-zen-browser-src-patched-1.12.5b.drv-0/source/node_modules/@zen-browser/surfer/dist/utils/task-list.js:73:21)
       >       • async applyPatches (/private/tmp/nix-build-firefox-zen-browser-src-patched-1.12.5b.drv-0/source/node_modules/@zen-browser/surfer/dist/commands/patches/command.js:105:5)
       >
       > 00:00:01 Exiting due to error.
```
Still broken here because for some reason engine folder is not being created.
