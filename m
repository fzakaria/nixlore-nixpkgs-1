From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: fix cross compilation
Date: Sun, 28 Jul 2024 19:48:34 +0000
Message-ID: <330716.rc1694313449@nixpkgs.nixlore.dev>
In-Reply-To: <330716.rc1694311265@nixpkgs.nixlore.dev>
References: <330716@nixpkgs.nixlore.dev> <330716.rc1694311265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330716#discussion_r1694313449
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
> @@ -30,7 +31,7 @@ buildGoModule rec {
>      "-X cuelang.org/go/cmd/cue/cmd.version=v${version}"
>    ];
>  
> -  postInstall = ''

I think we should at least have an option to do that. It’s really weird to implicitly get a cut down version of the package just because build platform cannot execute code built for the host platform.
