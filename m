From: "Deliganli" <Deliganli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] deemix: init at 4.3.0
Date: Wed, 30 Jul 2025 10:25:08 +0000
Message-ID: <377354.c3135710157@nixpkgs.nixlore.dev>
In-Reply-To: <377354@nixpkgs.nixlore.dev>
References: <377354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377354#issuecomment-3135710157
X-GitHub-Login: Deliganli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this doesn't seem to work anymore
`pnpmDeps.fetchDeps` requires `fetcherVersion` defined.
I have set `fetcherVersion = 1`, `hash = ""`, rebuilt, got the new hash and updated the field.
On the next run, it is stuck with below line;
```
building deemix-4.3.0 (installPhase): Progress: resolved 733, reused 665, downloaded 0, added 666
```
When checking logs, it seems it tries to download some more packages during the `installPhase`
```
 WARN  GET https://registry.npmjs.org/turbo/-/turbo-2.2.3.tgz error (EAI_AGAIN). Will retry in 1 minute. 1 retries left.
Progress: resolved 733, reused 665, downloaded 0, added 666
 WARN  GET https://registry.npmjs.org/tsx/-/tsx-4.19.2.tgz error (EAI_AGAIN). Will retry in 10 seconds. 2 retries left.
Progress: resolved 733, reused 665, downloaded 0, added 666
 EAI_AGAIN  request to https://registry.npmjs.org/@changesets/cli/-/cli-2.27.9.tgz failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org

FetchError: request to https://registry.npmjs.org/@changesets/cli/-/cli-2.27.9.tgz failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org
    at ClientRequest.<anonymous> (/nix/store/srq1vispgz20x3pmhi5b632d5x033fzi-pnpm-9.15.9/libexec/pnpm/dist/pnpm.cjs:67084:18)
    at ClientRequest.emit (node:events:518:28)
    at emitErrorEvent (node:_http_client:104:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:530:35)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
Progress: resolved 733, reused 665, downloaded 0, added 666
```
Tried combinations of `fetcherVersion = 2` and newer versions of the package `4.3.3`. Same result
