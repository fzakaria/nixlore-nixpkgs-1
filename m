From: "GDWR" <GDWR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-plugin (github-copilot)
Date: Mon, 21 Apr 2025 12:03:17 +0000
Message-ID: <400317.c2818277518@nixpkgs.nixlore.dev>
In-Reply-To: <400317@nixpkgs.nixlore.dev>
References: <400317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400317#issuecomment-2818277518
X-GitHub-Login: GDWR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the method used to gather two variables from some JS code will not work any more. Below is the snippet from the last and current copilot-language-server

`last` 
```js
    var PAYLOAD_POSITION = '46205192              ' | 0;
    var PAYLOAD_SIZE = '13330529          ' | 0;
    var PRELUDE_POSITION = '59535721              ' | 0;
    var PRELUDE_SIZE = '82866             ' | 0;
    if (!PRELUDE_POSITION) {
      // no prelude - remove entrypoint from argv[1]
      process.argv.splice(1, 1);
      return { undoPatch: true };
    }
```

`current`
```js
    var PAYLOAD_POSITION = '// PAYLOAD_POSITION //' | 0;
    var PAYLOAD_SIZE = '// PAYLOAD_SIZE //' | 0;
    var PRELUDE_POSITION = '// PRELUDE_POSITION //' | 0;
    var PRELUDE_SIZE = '// PRELUDE_SIZE //' | 0;
    if (!PRELUDE_POSITION) {
      // no prelude - remove entrypoint from argv[1]
      process.argv.splice(1, 1);
      return { undoPatch: true };
    }
```

---

Looks like the method used is [documented here](https://github.com/ktor/nixos/blob/e6fdc00217f5e379ebe8e2d75c2d88724be20240/overlays/idea/default.nix#L23-L33). A new method to gather the `PAYLOAD_POSITION` and `PRELUDE_POSITION` will need to be cooked up, as it appears as tho they are stored elsewhere now.

---

Until then, I'll just use an overlay to use a previous versions. Unless I find some time to dig into this more.
