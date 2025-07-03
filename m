From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Thu, 03 Jul 2025 18:54:41 +0000
Message-ID: <394621.c3033277256@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#issuecomment-3033277256
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @james-atkins did your suggested change fix the following error for you?

```
   Collecting page data  .   Collecting page data  ..   Collecting page data  ...DOMException [InvalidCharacterError]: Invalid character
    at atob (node:buffer:1302:13)
    at new qr (/build/spliit/node_modules/@prisma/client/runtime/library.js:115:8540)
    at Sl (/build/spliit/node_modules/@prisma/client/runtime/library.js:118:71)
    at new t (/build/spliit/node_modules/@prisma/client/runtime/library.js:131:4651)
    at 13538 (/build/spliit/.next/server/app/groups/[groupId]/expenses/export/json/route.js:1:5572)
    at t (/build/spliit/.next/server/webpack-runtime.js:1:128)
    at 45047 (/build/spliit/.next/server/app/groups/[groupId]/expenses/export/json/route.js:1:671)
    at t (/build/spliit/.next/server/webpack-runtime.js:1:128)
    at t (/build/spliit/.next/server/app/groups/[groupId]/expenses/export/json/route.js:1:5671)
    at /build/spliit/.next/server/app/groups/[groupId]/expenses/export/json/route.js:1:5704 {
  clientVersion: '6.7.0'
}

   Collecting page data  .> Build error occurred
   Collecting page data  .Error: Failed to collect page data for /groups/[groupId]/expenses/export/json
    at /build/spliit/node_modules/next/dist/build/utils.js:1269:15
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5) {
  type: 'Error'
}
   Collecting page data  .
   
```

This seem related to prisma, but sadly even occurs for me when using the Debian binaries.
