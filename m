From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Taskopen: 1.1.5 -> 2.0.1
Date: Fri, 07 Jun 2024 07:06:17 +0000
Message-ID: <297473.rc1630745562@nixpkgs.nixlore.dev>
In-Reply-To: <297473.patch.d43432a3a751@nixpkgs.nixlore.dev>
References: <297473@nixpkgs.nixlore.dev> <297473.patch.d43432a3a751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297473#discussion_r1630745562
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/taskopen/default.nix b/pkgs/applications/misc/taskopen/default.nix
> @@ -1,42 +1,49 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "ValiValpas";
> +    owner = "jschlatow";
>      repo = "taskopen";
> -    rev = "v${version}";
> -    sha256 = "sha256-/xf7Ph2KKiZ5lgLKk95nCgw/z9wIBmuWf3QGaNebgHg=";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-Gy0QS+FCpg5NGSctVspw+tNiBnBufw28PLqKxnaEV7I=";

Just a note: upstream is vulnerable to repo-jacking
Isn't an issue for Nix because we check hash (except that update bot may be vulnerable).
Also, in the future, builds referring to the old version may fail. What is sad.

If you have contact to owner, please alert him.
