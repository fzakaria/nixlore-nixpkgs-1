From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.4
Date: Wed, 10 Apr 2024 07:22:47 +0000
Message-ID: <301804.rc1558974743@nixpkgs.nixlore.dev>
In-Reply-To: <301804.rc1558894035@nixpkgs.nixlore.dev>
References: <301804@nixpkgs.nixlore.dev> <301804.rc1558894035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301804#discussion_r1558974743
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keydb/package.nix b/pkgs/by-name/ke/keydb/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "keydb";
> +  version = "6.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "snapchat";
> +    repo = pname;

Mostly yes, see https://github.com/NixOS/nixpkgs/issues/277994. My understanding is that despite using `rec` or not, `repo = pname` doesn't carry any true associativity (i.e. when one changes, the referenced value should also change). And it's even less intuitive to view.
