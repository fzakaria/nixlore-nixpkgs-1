From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: init at 1.9.1
Date: Sun, 12 Jan 2025 11:30:33 +0000
Message-ID: <371658.rc1912428740@nixpkgs.nixlore.dev>
In-Reply-To: <371658.rc1908019804@nixpkgs.nixlore.dev>
References: <371658@nixpkgs.nixlore.dev> <371658.rc1908019804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371658#discussion_r1912428740
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "wavelog";
> +  version = "1.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "wavelog";
> +    repo = pname;
> +    rev = version;

The motivation is explained in the PR adding that https://github.com/NixOS/nixpkgs/pull/355973

And as you are also had `rev = version`, it's exactly matching the motivation. 

tldr (the PR): if you have a branch that has the same name as the version it gets ambiguous what is fetched.
The `tag` argument makes sure that the tag is fetched
