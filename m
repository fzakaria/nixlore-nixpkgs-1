From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Mon, 23 Dec 2024 18:07:02 +0000
Message-ID: <367650.rc1896005673@nixpkgs.nixlore.dev>
In-Reply-To: <367650.rc1895857491@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.rc1895857491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1896005673
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +let
> +  info =
> +    (builtins.fromJSON (builtins.readFile ./info.json))."${stdenvNoCC.targetPlatform.system}"
> +      or (throw "notion-app: unsupported system ${stdenvNoCC.targetPlatform.system}");
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "notion-app";
> +

Yes, at least in this case. There is a lot of examples on how stuff is ordered in package definitions in the repo tho.

Rule of thumb is to follow the ordering of how stuff happens. It's normal at first to be a bit lost on these stuff but as you are dealing with more PRs you get more familiar to how stuff is handled.

Basically the following
- name and pname
- fetch
- unpack
- patch
- configure
- build
- install
- fixup
- passthru
- meta
