From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2024.04.2+764 -> 2024.12.1+563
Date: Fri, 28 Feb 2025 15:18:33 +0000
Message-ID: <384339.c2690909260@nixpkgs.nixlore.dev>
In-Reply-To: <384339@nixpkgs.nixlore.dev>
References: <384339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384339#issuecomment-2690909260
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following on aarch64-darwin:

```
node:events:496
      throw er; // Unhandled 'error' event
      ^

Error: read ECONNRESET
    at TLSWrap.onStreamRead (node:internal/stream_base_commons:216:20)
Emitted 'error' event on ClientRequest instance at:
    at emitErrorEvent (node:_http_client:104:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:518:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
  errno: -54,
  code: 'ECONNRESET',
  syscall: 'read'
}

Node.js v22.14.0
error: builder for '/nix/store/nw52zy74vsybwkjdsj1a1wahcjvrx8s5-offline.drv' failed with exit code 1;
       last 25 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > downloading https://registry.yarnpkg.com/@automerge/automerge-wasm/-/automerge-wasm-0.2.4.tgz
       > downloading https://registry.yarnpkg.com/@automerge/automerge/-/automerge-2.1.0-alpha.5.tgz
       > downloading https://registry.yarnpkg.com/@babel/code-frame/-/code-frame-7.12.11.tgz
       > downloading https://registry.yarnpkg.com/@babel/code-frame/-/code-frame-7.18.6.tgz
       > node:events:496
       >       throw er; // Unhandled 'error' event
       >       ^
       >
       > Error: read ECONNRESET
       >     at TLSWrap.onStreamRead (node:internal/stream_base_commons:216:20)
       > Emitted 'error' event on ClientRequest instance at:
       >     at emitErrorEvent (node:_http_client:104:11)
       >     at TLSSocket.socketErrorListener (node:_http_client:518:5)
       >     at TLSSocket.emit (node:events:518:28)
       >     at emitErrorNT (node:internal/streams/destroy:170:8)
       >     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
       >     at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
       >   errno: -54,
       >   code: 'ECONNRESET',
       >   syscall: 'read'
       > }
       >
       > Node.js v22.14.0
       For full logs, run:
         nix log /nix/store/nw52zy74vsybwkjdsj1a1wahcjvrx8s5-offline.drv
error: 1 dependencies of derivation '/nix/store/yya11gbg3a4c86lira6rivppmf9xk51n-RStudio-2024.12.1+563.drv' failed to build
```
