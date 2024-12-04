From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: fix passthru tests
Date: Wed, 04 Dec 2024 13:46:28 +0000
Message-ID: <354018.c2517449494@nixpkgs.nixlore.dev>
In-Reply-To: <354018@nixpkgs.nixlore.dev>
References: <354018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354018#issuecomment-2517449494
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've had to disable the tests in another. I believe the issue is that the CLI also launches the GUI ([Nexus-Mods/NexusMods.App#2179](https://github.com/Nexus-Mods/NexusMods.App/issues/2179)), which I assume will not work in the stdenv sandbox?

This proved incorrect.

Ensuring `XDG_STATE_HOME` and `XDG_DATA_HOME` exist and are writable is enough for all passthru tests to pass.

I guess it was failing while attempting to write its initial state and/or logs.

This PR now fixes the passthru tests without needing to disable any of them.
