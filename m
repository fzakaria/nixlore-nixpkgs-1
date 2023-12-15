From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: apply patch "Fix aarch64 msmatrix code"
Date: Fri, 15 Dec 2023 19:14:29 +0000
Message-ID: <274504.rc1428384633@nixpkgs.nixlore.dev>
In-Reply-To: <274504.rc1428329663@nixpkgs.nixlore.dev>
References: <274504@nixpkgs.nixlore.dev> <274504.rc1428329663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274504#discussion_r1428384633
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      url = "https://github.com/sadko4u/${pname}/releases/download/${version}/${pname}-src-${version}.tar.gz";

No, that confused me at first too, but it's just that the project was split up into these smaller modules starting from 1.2.x (which we already have), and these are now bundled together in the release tarball. Patches are submitted to the respective module repository, and then pulled in in the next lsp-plugins release (this one is scheduled for December 24th).
