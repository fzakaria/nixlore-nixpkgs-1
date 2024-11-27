From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Wed, 27 Nov 2024 23:16:39 +0000
Message-ID: <359152.rc1861335971@nixpkgs.nixlore.dev>
In-Reply-To: <359152.rc1861321541@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.rc1861321541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1861335971
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdeb/default.nix b/pkgs/build-support/fetchdeb/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +in
> +fetchurl (
> +  args
> +  // {
> +    inherit name;
> +    nativeBuildInputs = [ dpkg ];
> +    downloadToTemp = true;
> +    recursiveHash = true;

It gets overwritten anyway so setting it to a falsy value would have no effect. I could add a warn if you'd like.
