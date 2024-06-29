From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: `compat add` adds the unwrapped executable
Date: Sat, 29 Jun 2024 21:02:38 +0000
Message-ID: <295902.c2198334271@nixpkgs.nixlore.dev>
In-Reply-To: <295902@nixpkgs.nixlore.dev>
References: <295902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295902#issuecomment-2198334271
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a bash quirk. It overrides argv0 to be the script's name unconditionally IIRC.

The "proper" solution here would be to stop wrapping entirely. Perhaps you could simply concat a writeShellApplication with the original script.
