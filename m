From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.spotifyd` generates incorrect/incomplete systemd service
Date: Wed, 30 Jul 2025 07:17:17 +0000
Message-ID: <354825.c3135134918@nixpkgs.nixlore.dev>
In-Reply-To: <354825@nixpkgs.nixlore.dev>
References: <354825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354825#issuecomment-3135134918
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream discussion from the pulse days as to why system-wide mode is discouraged: https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/WhatIsWrongWithSystemWide/

> System mode is around for usage on thin client or embedded setups, where no real local user exists, where access is exclusively via the network, and where state data is flushed on each session termination.

This describes my use-case, and perhaps others', so maybe requiring (perhaps via assert) system-wide mode makes sense. However, I am a bit concerned by:

> When in system mode, shared memory data transport is disabled for security reasons, which means: much higher memory usage and CPU load in system mode 

I wonder if this is still true for pipewire.
