From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minutor: init at 2.21.0
Date: Sun, 17 Nov 2024 13:38:13 +0000
Message-ID: <356699.rc1845467060@nixpkgs.nixlore.dev>
In-Reply-To: <356699.rc1845441205@nixpkgs.nixlore.dev>
References: <356699@nixpkgs.nixlore.dev> <356699.rc1845441205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356699#discussion_r1845467060
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minutor/package.nix b/pkgs/by-name/mi/minutor/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "minutor";
> +  version = "2.21.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mrkite";
> +    repo = finalAttrs.pname;

There's no measurable difference between having both `repo` and `rev` depend on `finalAttrs` and just `rev`. I even had a benchmark run where it was slightly faster *with* `repo` being dynamic.
