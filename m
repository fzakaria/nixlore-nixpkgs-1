From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emocli: init at 1.0.0
Date: Sat, 11 Nov 2023 21:06:18 +0000
Message-ID: <266900.rc1390286177@nixpkgs.nixlore.dev>
In-Reply-To: <266900.patch.1c37d53709c5@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev> <266900.patch.1c37d53709c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900#discussion_r1390286177
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emocli/package.nix b/pkgs/by-name/em/emocli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +nimPackages.buildNimPackage {
> +  pname = "emocli";
> +  version = "1.0.0";
> +  src = fetchFromGitLab {
> +    owner = "AsbjornOlling";
> +    repo = "emocli";
> +    rev = "ec2d385b0572ad0b763f8b831284310393ac83c4";

As this looks like it is your repo, I think it would be best that you made a tag for your release and then replaced this line with:
```suggestion
    rev = "v${version}";
```
