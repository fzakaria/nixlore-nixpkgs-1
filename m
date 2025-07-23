From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: cherry-pick upstream bug fix affecting tmux
Date: Wed, 23 Jul 2025 09:31:37 +0000
Message-ID: <425291.rc2224971711@nixpkgs.nixlore.dev>
In-Reply-To: <425291.rc2207318547@nixpkgs.nixlore.dev>
References: <425291@nixpkgs.nixlore.dev> <425291.rc2207318547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425291#discussion_r2224971711
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
> @@ -113,6 +113,12 @@ stdenv.mkDerivation {
>      )
>      ++ [
>        ./patches/256-color-resources.patch
> +      (fetchPatchFromAUR {

Why not use the following source?

~~~
fetchpatch {
          name = "fix-osc-responses-with-7-bit-st.patch";
          url = "https://github.com/exg/rxvt-unicode/commit/417b540d6dba67d440e3617bc2cf6d7cea1ed968.patch";
          sha256 = "hnRfQc4jPiBrm06nJ3I7PHdypUc3jwnIfQV3uMYz+/Y=";
        };
~~~
