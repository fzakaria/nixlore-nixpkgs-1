From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Sun, 03 Nov 2024 14:45:32 +0000
Message-ID: <337069.r2411871168@nixpkgs.nixlore.dev>
In-Reply-To: <337069@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#pullrequestreview-2411871168
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Interest yes, time *ehhhh*. Will try.

Please fetch & apply https://github.com/dpjudas/SurrealEngine/pull/142 as a `patches` entry, or bump if it gets merged before you get to it, to fix building on aarch64-linux (haven't tested running yet).

Also, during `configurePhase`:

```
-- Checking for modules 'wayland-client++;wayland-client-extra++;wayland-client-unstable++;wayland-cursor++;xkbcommon>=0.5.0'
--   No package 'xkbcommon' found
```

Needs `libxkbcommon` in `buildInputs` to be happy with that search. Continues then with

```
-- Checking for modules 'wayland-client++;wayland-client-extra++;wayland-client-unstable++;wayland-cursor++;xkbcommon>=0.5.0'
--   Found wayland-client++, version 1.0.0
--   Found wayland-client-extra++, version 1.0.0
--   Found wayland-client-unstable++, version 1.0.0
--   Found wayland-cursor++, version 1.0.0
--   Found xkbcommon, version 1.7.0
Package wayland-client was not found in the pkg-config search path.
Perhaps you should add the directory containing `wayland-client.pc'
to the PKG_CONFIG_PATH environment variable
Package 'wayland-client', required by 'wayland-client++', not found
Package wayland-client was not found in the pkg-config search path.
Perhaps you should add the directory containing `wayland-client.pc'
to the PKG_CONFIG_PATH environment variable
Package 'wayland-client', required by 'wayland-client++', not found
Package wayland-client was not found in the pkg-config search path.
Perhaps you should add the directory containing `wayland-client.pc'
to the PKG_CONFIG_PATH environment variable
Package 'wayland-client', required by 'wayland-client++', not found
Package wayland-client was not found in the pkg-config search path.
Perhaps you should add the directory containing `wayland-client.pc'
to the PKG_CONFIG_PATH environment variable
Package 'wayland-client', required by 'wayland-client++', not found
```

Haven't checked if it's 100% happy with that arrangement already, otherwise the following would need to be added to `buildInputs` as well: `wayland libffi`
