From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests.lomiri*: Optimise
Date: Wed, 16 Apr 2025 10:58:53 +0000
Message-ID: <398413.c2809216909@nixpkgs.nixlore.dev>
In-Reply-To: <398413@nixpkgs.nixlore.dev>
References: <398413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398413#issuecomment-2809216909
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### `nixosTests.lomiri-calculator-app`

Aside from the *depressingly slow* speed of the machine:

```
(finished: waiting for the X11 server, in 872.66 seconds)
(finished: waiting for a window to appear, in 173.61 seconds)
```

..., it's the same issue that I tried to work around with a sleep (calculation being requested before the math library is initialised):
```
machine: sending keys '22*16\n'
(finished: sending keys '22*16\n', in 0.07 seconds)
machine: waiting for 352 to appear on screen
machine # [PERFORMANCE]: Last frame took 40226 ms to render.
machine # qml: [LOG]: Unable to calculate formula : "22*16", math.js: TypeError: Cannot call method 'evaluate' of null
```

So I'll prolly have to make the sleep *much* longer.

##### `nixosTests.lomiri-camera-app`

A test in `lomiri.lomiri-thumbnailer` is failing. Failure is happening [here](https://gitlab.com/ubports/development/core/lomiri-thumbnailer/-/blob/b7f1055e36cd6e33314bb9f6648f93e977a33267/src/vs-thumb/thumbnailextractor.cpp#L196-217).

Reverting https://github.com/NixOS/nixpkgs/commit/fb659abc4eba5583d521c5bbd6ec141640367b21 (part of https://github.com/NixOS/nixpkgs/pull/390268) fixes the failure. Not sure why yet.

Extracting analysis of this to #399599, just to keep this on the topic of improving the tests.

##### `nixosTests.lomiri-clock-app`

Simiiar to the calculator app: Machine very slow, sleeps not long enough to accelerate OCR:

```
(finished: waiting for a window to appear, in 55.08 seconds)
machine: must succeed: sleep 15
[...]
(finished: must succeed: sleep 15, in 17.91 seconds)
machine: waiting for (Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday|City|Alarms) to appear on screen
[...]
(finished: waiting for (Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday|City|Alarms) to appear on screen, in 1259.08 seconds)
```

(The app then gets closed & restarted to test localisation, where it then times out while looking for the localised strings)
