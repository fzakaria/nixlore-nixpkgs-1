From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass: fix login failures caused by missing TLS certificates
Date: Tue, 12 Nov 2024 09:57:03 +0000
Message-ID: <355388.c2470086906@nixpkgs.nixlore.dev>
In-Reply-To: <355388@nixpkgs.nixlore.dev>
References: <355388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355388#issuecomment-2470086906
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @SebTM and @luftmensch-luftmensch for double-checking.

Just to give a bit of context: with my latest PR (#354181) I broke the TLS certificates validation. It turns out, the TLS are embedded into the binary, so we cannot let Electron figure out whether we are using ASAR or not. This new change will copy the assets somewhere in the derivation's path and hardcode it into the source code, rebuilding the ASAR. This way, we can force Electron to work in ASAR mode and be able to load the tray icon from outside the ASAR and the TLS Certificates from the binary itself (hope it is clear).

Sorry for creating a new bug (#355095), hopefully this is the _final_ version (I tested it thoroughly this time :D)
