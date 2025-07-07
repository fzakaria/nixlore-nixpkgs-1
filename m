From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twenty: init at 1.0.4
Date: Mon, 07 Jul 2025 12:15:48 +0000
Message-ID: <423186.c3044786679@nixpkgs.nixlore.dev>
In-Reply-To: <423186@nixpkgs.nixlore.dev>
References: <423186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423186#issuecomment-3044786679
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuyuyureka I think this might be hitting an edge case that is currently not handled by the offline patch? `fetchYarnBerryDeps` completes successfully but then `yarnBerryConfigHook` fails:
```log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kmijs9a9kc7cx7h620dbydjz3bb6js2r-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/lrfagcciz7pz70gzxbcpdw05nsvsadgv-0001-treeverse-dep.patch
patching file yarn.lock
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing yarnBerryConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/ggxlcmxnzrmsr6ypa61bv7gqszl90nvy-offline/yarn.lock
Validating consistency of missing-hashes.json
➤ YN0000: Successfully set enableTelemetry to false
➤ YN0000: Successfully set enableGlobalCache to false
➤ YN0000: · Yarn 4.9.2
➤ YN0000: ┌ Resolution step
➤ YN0001: │ RequestError: getaddrinfo EAI_AGAIN registry.yarnpkg.com
    at ClientRequest.<anonymous> (/nix/store/j3y1amywfmf9mh9v8qvkydr5y0zq12cp-yarn-berry-offline-4.9.2/bin/yarn:146:14258)
    at Object.onceWrapper (node:events:633:26)
    at ClientRequest.emit (node:events:530:35)
    at c.emit (/nix/store/j3y1amywfmf9mh9v8qvkydr5y0zq12cp-yarn-berry-offline-4.9.2/bin/yarn:141:22975)
    at emitErrorEvent (node:_http_client:104:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:518:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:122:26)
➤ YN0000: └ Completed in 1m 5s
➤ YN0000: · Failed with errors in 1m 5s
```
Edit: this was caused by upstream's yarnrc setting `enableHardenedMode: true` which:

> will automatically enable the --check-resolutions and --refresh-lockfile flags when running yarn [install](https://yarnpkg.com/cli/install), which should protect you against most attacks caused by [lockfile poisoning](https://snyk.io/blog/why-npm-lockfiles-can-be-a-security-blindspot-for-injecting-malicious-modules/), at the cost of a little bit of install speed

Unfortunately this requires network access, so we should explicitly set `YARN_ENABLE_HARDENED_MODE=0` in `yarnBerryConfigHook` to ensure it's never enabled when running `@yarn_offline@`.
