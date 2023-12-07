From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vibrantLinux: init at 2.1.10
Date: Thu, 07 Dec 2023 03:20:25 +0000
Message-ID: <272579.rc1418262044@nixpkgs.nixlore.dev>
In-Reply-To: <272579.rc1418170026@nixpkgs.nixlore.dev>
References: <272579@nixpkgs.nixlore.dev> <272579.rc1418170026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272579#discussion_r1418262044
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvibrant/package.nix b/pkgs/by-name/li/libvibrant/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "libvibrant";
> +  version = "2100c09";
> +
> +  src = fetchFromGitHub {
> +    owner = "libvibrant";
> +    repo = pname;

Because, in short words, Nix is not a macro language.

There is no a priori connection between `pname` and `src.repo`. They are the same here by a convention established by the upstream devteam, not by something else enforcing this.
Indeed, many other softwares do not follow this pattern. 
What about openmsx, where `src.repo == OpenMSX`. What should we do on this case? A `pname = lowercase(src.repo);`?
What about PIL, the defunct Python Imaging Library? Its source code was stored on a tarball with name `Imaging-${version}.tgz`. I can't imagine how to transform from pil to Imaging...

As an exercise, just try to change each and every occurrence of `libvibrant` to `pname`. What is the gain besides a mess of string interpolations?

Also, it creates a chain of dependencies between lines of code that otherwise would work fine without that interleaved dependency. Such dependencies make a little bit harder to reason statically about the code.
