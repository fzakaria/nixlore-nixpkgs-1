From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emocli: init at 1.0.0
Date: Sun, 12 Nov 2023 20:53:03 +0000
Message-ID: <266900.rc1390480550@nixpkgs.nixlore.dev>
In-Reply-To: <266900.patch.1c37d53709c5@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev> <266900.patch.1c37d53709c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900#discussion_r1390480550
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emocli/package.nix b/pkgs/by-name/em/emocli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +nimPackages.buildNimPackage rec {
> +  pname = "emocli";
> +  version = "1.0.0";
> +  src = fetchFromGitLab {
> +    owner = "AsbjornOlling";
> +    repo = "emocli";
> +    rev = "v${version}";

Because of how you created the tag this should be:
```suggestion
    rev = version;
```

It can't build without this change.
