From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Sun, 27 Oct 2024 10:18:59 +0000
Message-ID: <346886.c2439943452@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2439943452
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The while loop before only checks for any connection. Imho, this is clearly wrong.

Yeah, that's probably the culprit. That postgresql is up is guaranteed there anyways because ExecStartPost gets invoked _after_ psotgresql notified systemd about being able to accept connections.
