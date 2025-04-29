From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/postgresql: move database and user creation into own unit
Date: Tue, 29 Apr 2025 13:40:58 +0000
Message-ID: <400018.c2838969100@nixpkgs.nixlore.dev>
In-Reply-To: <400018@nixpkgs.nixlore.dev>
References: <400018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400018#issuecomment-2838969100
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approach in here would probably also help with #346886, because the "long wait for read-write readiness" would not be part of `postStart` anymore, but part of the main script in the other service. Thus, there should not be any timeout concerns here.

Edit: That is, if we move the initialScript (and thus the "wait") in that separate unit as well, I guess.
