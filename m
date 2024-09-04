From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Wed, 04 Sep 2024 12:01:36 +0000
Message-ID: <328544.rc1743647616@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1739993868@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1739993868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1743647616
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +        --non-interactive \
> +        --offline
> +
> +    mkdir -p "$packageOut"
> +    tar -xzf "$TMPDIR/package-dist.tgz" \
> +        -C "$packageOut" \
> +        --strip-components 1 \
> +        package/

Inconclusive. `postlight-parser` fails with:
```
Running phase: installPhase
Executing yarnInstallHook
node:events:497
      throw er; // Unhandled 'error' event
      ^

SystemError [ERR_SYSTEM_ERROR]: A system error occurred: undefined returned undefined (undefined)
    at node:internal/fs/streams:437:10
    at FSReqCallback.wrapper [as oncomplete] (node:fs:824:5)
Emitted 'error' event on WriteStream instance at:
    at WriteStream.onerror (node:internal/streams/readable:1026:14)
    at WriteStream.emit (node:events:519:28)
    at emitErrorNT (node:internal/streams/destroy:169:8)
    at emitErrorCloseNT (node:internal/streams/destroy:128:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:82:21) {
  code: 'ERR_SYSTEM_ERROR',
  info: 'write failed',
  errno: [Getter/Setter],
  syscall: [Getter/Setter]
}

Node.js v20.16.0

gzip: stdin: unexpected end of file
tar: Unexpected EOF in archive
tar: Unexpected EOF in archive
tar: Error is not recoverable: exiting now
error: builder for '/nix/store/31j0f0al06pj1ygbyi5832rhl1q0vl4v-postlight-parser-2.2.3.drv' failed with exit code 2;
```
But `blade-formatter` works fine.

(darwin aarch64)
