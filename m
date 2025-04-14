From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asitop -> macpm: fix python application build (Darwin-only) and migrate to maintained fork 'macpm'
Date: Mon, 14 Apr 2025 07:50:24 +0000
Message-ID: <397213.rc2041599422@nixpkgs.nixlore.dev>
In-Reply-To: <397213.rc2041114371@nixpkgs.nixlore.dev>
References: <397213@nixpkgs.nixlore.dev> <397213.rc2041114371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397213#discussion_r2041599422
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macpm/package.nix b/pkgs/by-name/ma/macpm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = python3Packages.pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "visualcjy";
> +    repo = pname;
> +    rev = "7882d4c86c84bb23a8966ca57990de9b11397bd4";

There are several bugfix commits after the `0.24` tag on the repo - one of which is critical for correct operation (see history above for discussion about root-owned temp files).

I'm watching the `macpm` repo though and when the author pushes a new version tag I'll be happy to normalize this.
