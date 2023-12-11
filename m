From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic protocol not working
Date: Mon, 11 Dec 2023 19:20:12 +0000
Message-ID: <273608.c1850730580@nixpkgs.nixlore.dev>
In-Reply-To: <273608@nixpkgs.nixlore.dev>
References: <273608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273608#issuecomment-1850730580
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are two parts to this problem.

First, Heroic is using the [Electron protocol API](https://www.electronjs.org/docs/latest/api/protocol) to register `heroic://` as a protocol for `xdg-open` to find, and that is failing for some reason.
```console
WARNING: [Backend]:          Failed to register protocol with OS.
```

Second, Heroic is run inside an FHS environment wrapper (see [`buildFHSEnv`](https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments) in the Nixpkgs manual), which may be why Electron fails to register the protocol.

I just tried creating a desktop shortcut from Steam to see what that looked like for comparison, and nothing happened, not even a log message, although Steam uses Chromium Embedded Framework, not Electron, so that may not have been of much use anyway.

I might need help from someone more familiar with Electron and `buildFHSEnv` to figure out exactly why this operation is failing.
