From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Sun, 02 Jun 2024 16:09:49 +0000
Message-ID: <286124.c2143916977@nixpkgs.nixlore.dev>
In-Reply-To: <286124@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#issuecomment-2143916977
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These patches were quite a surprise to me: `XDG_RUNTIME_DIR` is not available by default in systemd services, but is in a normal ssh session. If you now create an abduco session within a systemd service, it will by default bind to a socket in a different directory than abduco (in a normal ssh session) will use when attempting to connect to that session.
