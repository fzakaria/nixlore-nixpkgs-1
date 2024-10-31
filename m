From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xar: fix Linux build on staging-next
Date: Thu, 31 Oct 2024 01:38:07 +0000
Message-ID: <352507.rc1823668239@nixpkgs.nixlore.dev>
In-Reply-To: <352507.patch.0a48b45c5af7@nixpkgs.nixlore.dev>
References: <352507@nixpkgs.nixlore.dev> <352507.patch.0a48b45c5af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352507#discussion_r1823668239
X-GitHub-Login: tie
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

Do we really have to check that the file exists? How does F_GETPATH on Darwin handle this case (e.g. fcntl after unlink)?
