From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.9.0 -> 0.10.0
Date: Sun, 27 Apr 2025 12:57:11 +0000
Message-ID: <402024.c2833446456@nixpkgs.nixlore.dev>
In-Reply-To: <402024@nixpkgs.nixlore.dev>
References: <402024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402024#issuecomment-2833446456
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that's what I arrived at too. In the impure environment rimraf would be provided as a devDependency of matrix-js-sdk, and before packing the git repository into a registry tarball (and then later into a cache .zip), yarn berry runs a yarn (v1) install to install the git dependency's build/dev dependencies. We can't do this, because we don't have an internet connection and the devDependencies of dependencies are not included in the lockfile. We'd have to kind of recursively prefetch the referenced npm/yarnv1/pnpm/yarn-berry lockfiles from the git dependencies and later run yarnConfigHook/pnpmConfigHook/npmConfigHook on them before packing, but I think that is a bit too complex right now.

What you could do however is adding the following yarn v1 offlineCache to the mix:

```
matrixJsSdkOfflineCache = fetchYarnDeps {
  yarnLock =  "${offlineCache}/checkouts/${matrixJsSdkRevision}/yarn.lock";
  hash = "...";
};

nativeBuildInputs = [
  yarnConfigHook
];
dontYarnInstallDeps = true;
preConfigure = ''
  cp -r $offlineCache writable
  pushd writable/checkouts/${matrixJsSdkRevision}/
  offlineCache=$matrixJsSdkOfflineCache yarnInstallConfigHook
  popd
  offlineCache=writable
'';
```

This would essentially separately fetch and install the dependencies of matrix-js-sdk and create a node_modules before yarn-berry attempts to run `yarn pack`.

...or just create a fake rimraf binary in the PATH
