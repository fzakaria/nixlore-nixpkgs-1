From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xar: fix Linux build on staging-next
Date: Fri, 08 Nov 2024 20:44:16 +0000
Message-ID: <352507.rc1835039339@nixpkgs.nixlore.dev>
In-Reply-To: <352507.rc1823668239@nixpkgs.nixlore.dev>
References: <352507@nixpkgs.nixlore.dev> <352507.rc1823668239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352507#discussion_r1835039339
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/patches/0020-Fall-back-to-readlink-on-Linux.patch b/pkgs/by-name/xa/xar/patches/0020-Fall-back-to-readlink-on-Linux.patch
> @@ -0,0 +1,57 @@
> [...]
> ++		close(fd);
> ++		return NULL;
> ++	}
> ++	if (readlink(proc_buff, &path_buff, PATH_MAX) < 0) {
> ++		close(fd);
> ++		return NULL;
> ++	}
> ++	// The filename is the file’s when the fd was created. Check to make sure it still exists.

Darwin tracks name changes for renames. When the file is unlinked, `F_GETPATH` appears to return the last name it had. It may be possible to track renames in Linux (not sure), but it’s probably not worth the effort. Bailing if the underlying file was removed or renamed seems like the safest/easiest option.
