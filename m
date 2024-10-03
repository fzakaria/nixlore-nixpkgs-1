From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auctex: remove
Date: Thu, 03 Oct 2024 05:52:48 +0000
Message-ID: <346026.rc1785665016@nixpkgs.nixlore.dev>
In-Reply-To: <346026.patch.3c5dfbe409f1@nixpkgs.nixlore.dev>
References: <346026@nixpkgs.nixlore.dev> <346026.patch.3c5dfbe409f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346026#discussion_r1785665016
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/auctex/default.nix b/pkgs/tools/typesetting/tex/auctex/default.nix
> @@ -1,41 +0,0 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
> -    hash = "sha256-Hn5AKrz4RmlOuncZklvwlcI+8zpeZgIgHHS2ymCUQDU=";
> -  };
> -
> -  buildInputs = [
> -    emacs
> -    ghostscript

The dependencies of this toplevel package and the one inside emacsPackages are different.  Maybe we should update emacsPackages.auctex as well.  According to auctex [manual][2], ghostscript and dvipng seem to be needed at runtime.  Could you verify the need of ghostscript and dvipng and their dependency type?

[2]: https://www.gnu.org/software/auctex/manual/auctex.html#Prerequisites
