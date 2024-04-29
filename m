From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Mon, 29 Apr 2024 15:02:42 +0000
Message-ID: <307726.c2082981634@nixpkgs.nixlore.dev>
In-Reply-To: <307726@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#issuecomment-2082981634
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `LUA_PATH` and `LUA_CPATH` env vars need to be set at runtime when the `cairo` feature is enabled (which it is by default). These need to point to the lua-lgi package. This can be done in `gappsWrapperArgs`.

Implementation in the repo version:

https://github.com/JakeStanger/ironbar/blob/d37547e046b50c418b6e388a249fd3e6aedfdd75/nix/default.nix#L75-L78
