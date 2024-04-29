From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.97 -> 0.98.2
Date: Mon, 29 Apr 2024 16:15:22 +0000
Message-ID: <307538.c2083145289@nixpkgs.nixlore.dev>
In-Reply-To: <307538@nixpkgs.nixlore.dev>
References: <307538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307538#issuecomment-2083145289
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a "general" guideline on which packages should be under a category or in `by-name`?

A very rough guideline is: `by-name` for the win!

- New packages should be on `by-name` except if they can't
  - Example: there are packages that use `darwin.apple_sdk.VERSION.callPackage`; they can't use by-name (yet), so use the old hierarchy for them
- Old packages can, optionally, be migrated to `by-name` (except if they can't - see above) **only** as part of refactoring or version update
  - This is because a mass migration is being planned; so, do not migrate an old package except in the cases above
