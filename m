From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geary: Clean up dependencies
Date: Sun, 22 Dec 2024 00:37:47 +0000
Message-ID: <367247.c2558282610@nixpkgs.nixlore.dev>
In-Reply-To: <367247@nixpkgs.nixlore.dev>
References: <367247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367247#issuecomment-2558282610
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Run-time dependency messaging-menu found: NO (tried pkgconfig and cmake)

just noticed it, not a new error. sounds like it's only used for optional Unity desktop integration. tried adding `ayatana-indicator-messages` to `buildInputs` since it provides that pkgconf module, but then the build failed with `Vala shared or static library 'MessagingMenu-1.0' not found`.

not a blocker, just dropping that here in case you recognize some easy fix for it.
