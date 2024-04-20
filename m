From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adbtuifm: init at 0.5.8
Date: Sat, 20 Apr 2024 10:55:13 +0000
Message-ID: <305495.rc1573245741@nixpkgs.nixlore.dev>
In-Reply-To: <305495.rc1573228271@nixpkgs.nixlore.dev>
References: <305495@nixpkgs.nixlore.dev> <305495.rc1573228271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305495#discussion_r1573245741
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbtuifm/package.nix b/pkgs/by-name/ad/adbtuifm/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  lib,
> +}:
> +buildGoModule rec {
> +  pname = "adbtuifm";
> +  version = "v0.5.8";
> +  src = fetchFromGitHub {
> +    owner = "darkhz";
> +    repo = pname;

the issue is that `pname` may be same ,but not directly related to say "repo"name, eg if someone forks a repo, package `pname` stays same ,but all other references need to be updated.

this may seem like a small nit pick, but for people looking after many packages is a real enough concern
