From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Sat, 08 Jun 2024 16:18:25 +0000
Message-ID: <286124.c2156092076@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2156092076
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would reduce surprise by being more consistent, but what about when there is no `/run/user/$UID`? Just fall through to `$HOME`/`/tmp`?

The wrapper script must only set `ABDUCO_SOCKET_DIR` if it was not already provided in the environment, otherwise there is no way to set a custom socket location.
