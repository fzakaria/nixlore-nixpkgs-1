From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatsu-dl: init at v 0.5
Date: Fri, 24 Jan 2025 14:26:57 +0000
Message-ID: <375562.rc1928764460@nixpkgs.nixlore.dev>
In-Reply-To: <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
References: <375562@nixpkgs.nixlore.dev> <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375562#discussion_r1928764460
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotatsu-dl/package.nix b/pkgs/by-name/ko/kotatsu-dl/package.nix
> @@ -0,0 +1,41 @@
> +{ pkgs }:

Never use `pkgs` in the top-level package inputs. Always directly import all that you need. So `stdenv`, `fetchFromGithub`, ... It allows for easier overrides of
the package.
