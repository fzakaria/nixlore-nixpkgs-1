From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsviewer-next: init at 1.2.5
Date: Thu, 21 Aug 2025 20:20:23 +0000
Message-ID: <405918.c3211963148@nixpkgs.nixlore.dev>
In-Reply-To: <405918@nixpkgs.nixlore.dev>
References: <405918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405918#issuecomment-3211963148
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/405918#discussion_r2274741371 did not work on darwin due to how it handles dangling processes.

The server needs to be spawned and waited until it's ready (by watching stdout), then killed after when we are done testing.

It turns out coproc is perfect for this, so I used that instead. Hopefully no other darwin-related incompatibilities result.

@ofborg eval
