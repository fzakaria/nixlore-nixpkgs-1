From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Tue, 11 Jun 2024 03:43:05 +0000
Message-ID: <315409.rc1634134637@nixpkgs.nixlore.dev>
In-Reply-To: <315409.rc1632326660@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.rc1632326660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1634134637
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ossia-score";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ossia";
> +    repo = "score";
> +    rev = "fd8efedb29be05ce3b7ea067fdfdcae6537ebb47";

hmm.. the problem is : the patch applies to a submodule, not to the main repo. I tried setting a path with: 

    extraPrefix = "/3rdparty/libossia";

in the fetchpatch invocation but to no avail.
