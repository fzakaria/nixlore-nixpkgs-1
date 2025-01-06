From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.41.1 -> 0.44.0, phoc: 0.41.0 -> 0.44.0, squeekboard: 1.41.0 -> 1.43.1
Date: Mon, 06 Jan 2025 11:51:15 +0000
Message-ID: <347307.c2572953514@nixpkgs.nixlore.dev>
In-Reply-To: <347307@nixpkgs.nixlore.dev>
References: <347307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347307#issuecomment-2572953514
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also remove
```nix
postPatch = ''
  # There are no schemas to compile.
  substituteInPlace meson.build \
    --replace 'glib_compile_schemas: true' 'glib_compile_schemas: false'
'';
```
from `phosh-mobile-settings.nix` since it no longer does anything.
