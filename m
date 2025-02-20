From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeus-cli: init at 1.6.7
Date: Thu, 20 Feb 2025 16:55:59 +0000
Message-ID: <383699.c2672099884@nixpkgs.nixlore.dev>
In-Reply-To: <383699@nixpkgs.nixlore.dev>
References: <383699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383699#issuecomment-2672099884
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems broken due to copying stuff from nix store:
```
❯ zeus create testing123
? What type of application do you want to create? APP
? Which OS version API to develop with? OS 1.0 API (Build products can run on devices with OS 1.0 and above)
? Which app template do you want to use? Empty
? Should this application contain a app-side component? Yes
? Should this application contain a settings component? Yes
? Which platforms of this application should be built? Amazfit Band 7
info  fetching template...
info  Create application using local template "Empty".


node:fs:1021
  binding.rename(
          ^

Error: EACCES: permission denied, rename '/home/user/tmp/zeus-test/testing123/_package.json' -> '/home/user/tmp/zeus-test/testing123/package.json'
    at Object.renameSync (node:fs:1021:11)
    at /nix/store/b36g1njy00nn6pv3rvsifnsvlcg1r262-zeus-cli-1.6.5/lib/node_modules/@zeppos/zeus-cli/private-modules/zeppos-app-utils/dist/modules/create/local-app.js:68:29
    at step (/nix/store/b36g1njy00nn6pv3rvsifnsvlcg1r262-zeus-cli-1.6.5/lib/node_modules/@zeppos/zeus-cli/private-modules/zeppos-app-utils/dist/modules/create/local-app.js:44:23)
    at Object.next (/nix/store/b36g1njy00nn6pv3rvsifnsvlcg1r262-zeus-cli-1.6.5/lib/node_modules/@zeppos/zeus-cli/private-modules/zeppos-app-utils/dist/modules/create/local-app.js:25:53)
    at /nix/store/b36g1njy00nn6pv3rvsifnsvlcg1r262-zeus-cli-1.6.5/lib/node_modules/@zeppos/zeus-cli/private-modules/zeppos-app-utils/dist/modules/create/local-app.js:19:71
    at new Promise (<anonymous>)
    at __awaiter (/nix/store/b36g1njy00nn6pv3rvsifnsvlcg1r262-zeus-cli-1.6.5/lib/node_modules/@zeppos/zeus-cli/private-modules/zeppos-app-utils/dist/modules/create/local-app.js:15:12)
    at createLocalApp (/nix/store/b36g1njy00nn6pv3rvsifnsvlcg1r262-zeus-cli-1.6.5/lib/node_modules/@zeppos/zeus-cli/private-modules/zeppos-app-utils/dist/modules/create/local-app.js:61:47)
    at /nix/store/b36g1njy00nn6pv3rvsifnsvlcg1r262-zeus-cli-1.6.5/lib/node_modules/@zeppos/zeus-cli/private-modules/zeppos-app-utils/dist/modules/create/index.js:248:56
    at step (/nix/store/b36g1njy00nn6pv3rvsifnsvlcg1r262-zeus-cli-1.6.5/lib/node_modules/@zeppos/zeus-cli/private-modules/zeppos-app-utils/dist/modules/create/index.js:67:23) {
  errno: -13,
  code: 'EACCES',
  syscall: 'rename',
  path: '/home/user/tmp/zeus-test/testing123/_package.json',
  dest: '/home/user/tmp/zeus-test/testing123/package.json'
}
```
