From: "reeseovine" <reeseovine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js-server: 1.38.0 -> 1.40.2
Date: Thu, 05 Dec 2024 17:05:26 +0000
Message-ID: <360527.c2520937555@nixpkgs.nixlore.dev>
In-Reply-To: <360527@nixpkgs.nixlore.dev>
References: <360527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360527#issuecomment-2520937555
X-GitHub-Login: reeseovine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get the following error when i try to send events from Home Assistant, with 1.40.2 but not 1.40.0, and i think it's a bug in zwave-js-server itself.
```text
Unexpected error ReferenceError: require is not defined
    at __assertType (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/@zwave-js/cc/build/esm/cc/MultilevelSwitchCC.js:36:45)
    at Proxy.set (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/@zwave-js/cc/build/esm/cc/MultilevelSwitchCC.js:354:13)
    at Proxy.<anonymous> (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/@zwave-js/cc/src/cc/MultilevelSwitchCC.ts:349:17)
    at ZWaveNode.setValue (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/zwave-js/src/lib/node/Node.ts:658:39)
    at NodeMessageHandler.handle (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/dist-esm/lib/node/message_handler.js:23:43)
    at Client.receiveMessage (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/dist-esm/lib/server.js:133:100)
    at WebSocket.<anonymous> (file:///nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/dist-esm/lib/server.js:54:45)
    at WebSocket.emit (node:events:518:28)
    at Receiver.receiverOnMessage (/nix/store/ymirlp3kk9k16mkvajr1c38w6isbsinv-zwave-js-server-1.40.2/lib/node_modules/@zwave-js/server/node_modules/ws/lib/websocket.js:1220:20)
    at Receiver.emit (node:events:518:28)
```
does this happen for anyone else? i would advise against merging until this is resolved.
