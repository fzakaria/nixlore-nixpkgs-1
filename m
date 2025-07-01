From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Jul 2025 21:39:11 +0000
Message-ID: <388463.c3025619100@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3025619100
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeaaaah, that’s the same as what I’m getting. It creates the directory with permissions 555 for some reason instead of 755 and then of course can’t write the compiled sieve file to it. That needs to be fixed first because otherwise it won’t be able to use any per-user directories, and we need per-user directories to work since it wants to create these temp files with the permissions of the corresponding user instead of the dovecot user.
