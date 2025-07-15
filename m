From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 64tass: init at 1.60.3243
Date: Tue, 15 Jul 2025 14:18:19 +0000
Message-ID: <425210.rc2207645254@nixpkgs.nixlore.dev>
In-Reply-To: <425210.rc2206523981@nixpkgs.nixlore.dev>
References: <425210@nixpkgs.nixlore.dev> <425210.rc2206523981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425210#discussion_r2207645254
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/64/64tass/package.nix b/pkgs/by-name/64/64tass/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  installFlags = [ "prefix=$(out)" ];
> +
> +  meta = {
> +    homepage = "https://tass64.sourceforge.net/";
> +    description = "multi pass optimizing macro assembler for the 65xx series of processors";
> +    license = lib.licenses.gpl2;

Look at the source.
1. If the code files contain GNU GPL header (those licenses have specific headers), which has lines [`under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.`](https://spdx.org/licenses/GPL-3.0-or-later.html), it's GPL-XXX-or-later.
2. Otherwise, if the build manifest (Pyproject, Cargo, Cabal, you name it) or another source of metadata (like those `metadata.xml` files) specifies `GPL-XXX-or-later`.
3. Otherwise, if metadata specifies `-only`, or if there's neither metadata nor headers at all, it's `-only`
