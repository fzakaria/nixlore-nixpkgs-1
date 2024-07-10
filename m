From: "dvasek-nic" <dvasek-nic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 09:29:22 +0000
Message-ID: <325996.c2220009937@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2220009937
X-GitHub-Login: dvasek-nic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error EROFS means that the **file system** is mounted read only. You are right that that error isn't handled by Knot and you would get `unknown system error` only. We will fix that.

Bear in mind that the directory specified by the `+backupdir` parameter is the backup itself (a Knot backup is a directory hierarchy), it **isn't** a directory into which you want create various backups.
