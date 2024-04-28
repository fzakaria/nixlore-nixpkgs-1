From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jtdx: init at unstable-2022-03-01
Date: Sun, 28 Apr 2024 15:43:33 +0000
Message-ID: <307230.rc1582205507@nixpkgs.nixlore.dev>
In-Reply-To: <307230.patch.14cc4c8b5f26@nixpkgs.nixlore.dev>
References: <307230@nixpkgs.nixlore.dev> <307230.patch.14cc4c8b5f26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307230#discussion_r1582205507
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jt/jtdx/package.nix b/pkgs/by-name/jt/jtdx/package.nix
> @@ -0,0 +1,11 @@
> +{ wsjtx, fetchgit, qt5 }:
> +wsjtx.overrideAttrs (old: {

I can see the logic behind leveraging the existing `wsjtx` drv since `jtdx` is a derivative work, but it would be a good idea to include a specific `jtdx` `meta` attribute. At which point are we really gaining anything by using `overrideAttrs`? the `wsjtx` drv for other reviewers context: https://github.com/NixOS/nixpkgs/blob/2cf2f3a306f5ea1f0e184b4317c4d50679ec49b3/pkgs/applications/radio/wsjtx/default.nix
