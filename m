From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3proxy: init
Date: Sat, 17 Feb 2024 17:29:29 +0000
Message-ID: <267421.rc1493373513@nixpkgs.nixlore.dev>
In-Reply-To: <267421.rc1493373342@nixpkgs.nixlore.dev>
References: <267421@nixpkgs.nixlore.dev> <267421.rc1493373342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267421#discussion_r1493373513
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3proxy/package.nix b/pkgs/by-name/s3/s3proxy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +let
> +  pname = "s3proxy";
> +in
> +maven.buildMavenPackage {
> +  inherit pname version mvnHash;
> +
> +  src = fetchFromGitHub {
> +    inherit hash;

I don't think defining `version`, `mvnHash` and  `hash` as parameter is a good way to define your package. The standard way I can think is merge everything inside the `buildMavenPackage` scope and set the `hash` inside the `fetchFromGithub` :+1: .
