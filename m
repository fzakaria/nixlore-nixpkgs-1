From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.{lomiri-camera-app,morph-browser,teleports}: Fix OCR
Date: Tue, 27 May 2025 21:23:24 +0000
Message-ID: <407601.c2914091009@nixpkgs.nixlore.dev>
In-Reply-To: <407601@nixpkgs.nixlore.dev>
References: <407601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407601#issuecomment-2914091009
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.lomiri-camera-app.v4l2-photo` on OfBorg aarch64-linux:
```
machine # Failed to start video surface due to main thread blocked.
machine # Failed to start video surface due to main thread blocked.
machine # Failed to start video surface due to main thread blocked.
machine # Failed to start video surface due to main thread blocked.
machine # Failed to start video surface due to main thread blocked.
machine # Failed to start video surface due to main thread blocked.
machine # [PERFORMANCE]: Last frame took 8640 ms to render.
[...]
machine # CameraBin error: "Internal data stream error."
```

~~If the QR one fails similarly, i will declare these to be another set of tests that aarch64-linux OfBorg just cannot handle for performance reasons.~~

Update: QR one fails in the same way. Will check on my ARM hardware just to be sure, then I'll proceed as stated above.

---

(Debugging why aarch64-linux OfBorg struggles with these…)

@ofborg test teleports
