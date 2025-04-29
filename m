From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomic-{cli,browser,server}: init at 0.40.0
Date: Tue, 29 Apr 2025 14:29:47 +0000
Message-ID: <402598.rc2066703600@nixpkgs.nixlore.dev>
In-Reply-To: <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
References: <402598@nixpkgs.nixlore.dev> <402598.patch.d86473738aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402598#discussion_r2066703600
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atomic-browser/package.nix b/pkgs/by-name/at/atomic-browser/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "atomicdata-dev";
> +    repo = "atomic-server";
> +    rev = "v${version}";
> +    hash = "sha256-iZRKgRQL/+6RavFMWEugpd8+sWgXgE+itqak5BZe51s=";
> +  };
> +in

I'm not sure how well this will work with `finalAttrs`. Let's just have this be inside `mkDerivation`.
