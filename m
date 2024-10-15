From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cliphist: 0.5.0 -> 0.6.1
Date: Tue, 15 Oct 2024 22:57:22 +0000
Message-ID: <348887.rc1802106950@nixpkgs.nixlore.dev>
In-Reply-To: <348887.patch.49473d408363@nixpkgs.nixlore.dev>
References: <348887@nixpkgs.nixlore.dev> <348887.patch.49473d408363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348887#discussion_r1802106950
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliphist/package.nix b/pkgs/by-name/cl/cliphist/package.nix
> @@ -2,25 +2,30 @@
> [...]
> +  version = "0.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "sentriz";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-U78G7X9x3GQg3qcBINni8jWa0wSXQu+TjYChuRPPcLE=";
> +    sha256 = "sha256-AWLcHUwFphfUt6gCal+/OqfRmXs7I1m2Xcshe7kPFxQ=";

Since you are adding an updateScript (and moving to by-name), I think some changes can also be applied to the derivation itself for the sake of following best practices.

```suggestion
    repo = "cliphist";
    rev = "refs/tags/v${version}";
    hash = "sha256-AWLcHUwFphfUt6gCal+/OqfRmXs7I1m2Xcshe7kPFxQ=";
```

Edit: formatting.
