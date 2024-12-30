From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js-server: 1.38.0 -> 1.40.2
Date: Mon, 30 Dec 2024 23:14:10 +0000
Message-ID: <360527.c2565998722@nixpkgs.nixlore.dev>
In-Reply-To: <360527@nixpkgs.nixlore.dev>
References: <360527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360527#issuecomment-2565998722
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i get the following error when i try to send events from Home Assistant, with 1.40.2 but not 1.40.0, and i think it's a bug in zwave-js-server itself.
>
> ```
> Unexpected error ReferenceError: require is not defined
>     at __assertType (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/@zwave-js/cc/build/esm/cc/MultilevelSwitchCC.js:36:45)
>     at Proxy.set (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/@zwave-js/cc/build/esm/cc/MultilevelSwitchCC.js:354:13)
>     at Proxy.<anonymous> (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/@zwave-js/cc/src/cc/MultilevelSwitchCC.ts:349:17)
>     at ZWaveNode.setValue (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/zwave-js/src/lib/node/Node.ts:658:39)
>     at NodeMessageHandler.handle (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/dist-esm/lib/node/message_handler.js:23:43)
>     at Client.receiveMessage (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/dist-esm/lib/server.js:133:100)
>     at WebSocket.<anonymous> (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/dist-esm/lib/server.js:54:45)
>     at WebSocket.emit (node:events:518:28)
>     at Receiver.receiverOnMessage (/nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/ws/lib/websocket.js:1220:20)
>     at Receiver.emit (node:events:518:28)
> ```
>
> does this happen for anyone else? i would advise against merging until this is resolved.

I got the same error. I think it's due to `package-lock.json` in upstream being out-of-date and pulling in an old version of `@zwave-js/cc`. The Github action to update the dependencies is failing because of a Typescript error. For now, I've been able to work around the issue by using a more up-to-date `package-lock.json` as well as some patches to fix the Typescript error.

This commit has the details - https://github.com/josephst/nixfiles/commit/72f9cfa52555868941a624e5e27af46e6391cad0
