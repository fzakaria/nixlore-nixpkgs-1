From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] janet: 1.31 -> 1.32.1
Date: Mon, 16 Oct 2023 20:00:53 +0000
Message-ID: <261147.rc1361206502@nixpkgs.nixlore.dev>
In-Reply-To: <261147.rc1359799857@nixpkgs.nixlore.dev>
References: <261147@nixpkgs.nixlore.dev> <261147.rc1359799857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261147#discussion_r1361206502
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -29,11 +36,26 @@ stdenv.mkDerivation rec {
>      $out/bin/janet -e '(+ 1 2 3)'
>    '';

Let's disable that test on darwin 

Removing this line https://github.com/janet-lang/janet/blob/cc5beda0d26c0b91fb28540291e950392cf59fc4/meson.build#L246 should work, There's no other mention of `suite-ev.janet` in the repo.
