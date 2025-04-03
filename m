From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/mythtv
Date: Thu, 03 Apr 2025 03:09:27 +0000
Message-ID: <382357.c2774328443@nixpkgs.nixlore.dev>
In-Reply-To: <382357@nixpkgs.nixlore.dev>
References: <382357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382357#issuecomment-2774328443
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some random thoughts (corrections appreciated!):

1. `/etc/mythtv/config.xml` requires the password for the mysql database. So how should we do this without putting the password in the nix store?
2. Assume mysql can be replaced by mariadb.
3. Does mythtv support socket based auth to mysql/mariadb? I suspect maybe not. I could be wrong.
4. I think the mysql service may not allow creating a mysql user with a password, in a secure manner.
5. Do we need to support having the database on a different machine to the backend?
6. We probably should support having the frontend on a different machine to the backend.
