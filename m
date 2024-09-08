From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 06:53:10 +0000
Message-ID: <276662.rc1749107501@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1749093163@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1749093163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749107501
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pname = "blivet";
> +  version = "3.10.1";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "storaged-project";
> +    repo = pname;
> +    rev = "${pname}-${version}";

Because a change in `pname` should not change anything in `src`. Even if you change `pname` you still want to fetch the same repo and use the same tag name structure. Here's an issue about that https://github.com/nix-community/nixpkgs-lint/issues/21
