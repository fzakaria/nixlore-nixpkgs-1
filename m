From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: prefer user env binaries at runtime
Date: Mon, 25 Nov 2024 16:30:37 +0000
Message-ID: <358883.r2458928993@nixpkgs.nixlore.dev>
In-Reply-To: <358883@nixpkgs.nixlore.dev>
References: <358883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358883#pullrequestreview-2458928993
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a clear improvement over the status quo but the PATH wrapping needs to go entirely. 

If UWSM has runtime executable dependencies, their paths should be passed explicitly at configure time or taken from a separate PATH environment variable that is not passed to the compositor etc.

Actually, why does UWSM pass PATH at all? That does not sound sane to me; the PATH for systemd services has nothing to do with what the PATH for the user session.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
