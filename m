From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.9.0 -> 0.10.0
Date: Sat, 26 Apr 2025 23:12:08 +0000
Message-ID: <402024.c2832723886@nixpkgs.nixlore.dev>
In-Reply-To: <402024@nixpkgs.nixlore.dev>
References: <402024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402024#issuecomment-2832723886
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to be from [here](https://github.com/yarnpkg/berry/blob/666aa3ac20de796e0159f9d4aa029715ccf5ec55/packages/yarnpkg-core/sources/scriptUtils.ts#L272)
```
[yuka@m1:~/proj/matrix-js-sdk]$ unshare -r -n

[root@m1:~/proj/matrix-js-sdk]# yarn set version classic --only-if-needed --yarn-path
➤ YN0000: Downloading https://classic.yarnpkg.com/latest.js
➤ YN0001: RequestError
    at ClientRequest.<anonymous> (/nix/store/fwxhj0lg6p0bsj8xs3n997mzsz8yqbb4-yarn-berry-4.9.1/bin/yarn:147:14258)
    at Object.onceWrapper (node:events:633:26)
    at ClientRequest.emit (node:events:530:35)
    at c.emit (/nix/store/fwxhj0lg6p0bsj8xs3n997mzsz8yqbb4-yarn-berry-4.9.1/bin/yarn:142:14855)
    at emitErrorEvent (node:_http_client:104:11)
    at TLSSocket.socketErrorListener (node:_http_client:518:5)
    at TLSSocket.emit (node:events:518:28)
    at emitErrorNT (node:internal/streams/destroy:170:8)
    at emitErrorCloseNT (node:internal/streams/destroy:129:3)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)AggregateError [EADDRNOTAVAIL]: 
    at internalConnectMultiple (node:net:1139:18)
    at internalConnectMultiple (node:net:1215:5)
    at internalConnectMultiple (node:net:1215:5)
    at internalConnectMultiple (node:net:1215:5)
    at internalConnectMultiple (node:net:1215:5)
    at defaultTriggerAsyncIdScope (node:internal/async_hooks:464:18)
    at GetAddrInfoReqWrap.emitLookup [as callback] (node:net:1549:7)
    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:132:8)
➤ YN0000: Failed with errors in 0s 189ms

[root@m1:~/proj/matrix-js-sdk]# 
```
We could update the yarn-berry offline patchset to remove this command and instead template an @yarnv1@ pointing to the binary from our yarn package in the later calls.
