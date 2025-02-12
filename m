From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 24.11 release note should mention that services.ddclient.usev4 uses a different syntax than services.ddclient.use
Date: Wed, 12 Feb 2025 18:58:48 +0000
Message-ID: <381485.c2654591472@nixpkgs.nixlore.dev>
In-Reply-To: <381485@nixpkgs.nixlore.dev>
References: <381485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381485#issuecomment-2654591472
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Coupled with the fact that ddclient module doesn't validate the config, it can causes someone (like me 😅) to simply change use to usev4, then forget to check that it ddclient still functions.

The same happened to me 😅 (I monitor services with systemd, but ddclient happily "succeeds" even when it fails.)

I looked at the usev4 NixOS option and saw that it has sensible defaults, so I removed my "usev4" config (that had been renamed from "use" for the NixOS 24.11 upgrade) and ddclient works again 🎉 

I'm open to suggestions how to handle this better.

CC @tomcur, due to introduction of the usev4 option, in https://github.com/NixOS/nixpkgs/pull/310303.
