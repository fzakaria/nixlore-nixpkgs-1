From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove `--preserve=mode` from `cp` in `defaultUnpack`
Date: Wed, 04 Jun 2025 23:55:25 +0000
Message-ID: <413959.c2942033505@nixpkgs.nixlore.dev>
In-Reply-To: <413959@nixpkgs.nixlore.dev>
References: <413959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413959#issuecomment-2942033505
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree on this:

> `mode` includes acls and xattrs. Those xattrs can include unsupported attrs on the destination file system -- i.e., if copying from nfs4 to ext fsetxattr can be called with system.nfs4_acl which is an unsupported operation on ext4. This will result in `cp: preserving permissions for ...: Operation not supported`.
