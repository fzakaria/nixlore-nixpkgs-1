From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Tue, 29 Oct 2024 07:46:03 +0000
Message-ID: <326778.rc1820282660@nixpkgs.nixlore.dev>
In-Reply-To: <326778.rc1818890704@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.rc1818890704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1820282660
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  readline,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "newlisp";
> +  version = "10.7.5";
> +
> +  src = fetchurl {

> leaving the unpacking process to an explicit, (easier-to) injectable phase may provides a better interface.

Could you give me a concrete example showing the benefits?

FYI, it indeed happened that upstream changed mtime of files in the tarball and thus invalidated our hash of `fetchurl`.

As I said above, I do not have a strong opinion on this and can merge this PR as is.
