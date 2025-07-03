From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 03 Jul 2025 02:22:43 +0000
Message-ID: <388463.c3030310414@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3030310414
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dovecot tries to write scripts not as its own user, but as the logged in user (i.e. YOUR user). Using a single directory for these is a bad idea (or may just straight up not work) when there are multiple users.

This works, but so does /tmp. The important question is, does this fix it creating the per-user dirs with the wrong permissions?
