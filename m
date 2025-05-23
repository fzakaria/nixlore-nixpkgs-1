From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-calculator-app: 4.0.2 -> 4.1.0
Date: Fri, 23 May 2025 11:00:06 +0000
Message-ID: <407159.c2904065677@nixpkgs.nixlore.dev>
In-Reply-To: <407159@nixpkgs.nixlore.dev>
References: <407159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407159#issuecomment-2904065677
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg aarch64-linux CI is as rough as usual:

```
machine: (finished: waiting for the X11 server, in 588.86 seconds)
[...]
machine: sending keys '22*16\n'
machine: (finished: sending keys '22*16\n', in 0.06 seconds)
machine: waiting for 352 to appear on screen
machine # [PERFORMANCE]: Last frame took 261 ms to render.
machine # qml: [LOG]: Unable to calculate formula : "22*16", math.js: TypeError: Cannot call method 'evaluate' of null
```

I guess I'll apply the "optimisation" from https://github.com/NixOS/nixpkgs/pull/398413 as well (minus the `wait_for_window`, as I assume that can still randomly fail)…
