From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leftwm-theme: init at 0.1.2, leftwm-config: init at 0-unstable-2024-03-23
Date: Fri, 19 Jul 2024 18:23:10 +0000
Message-ID: <317805.rc1684796050@nixpkgs.nixlore.dev>
In-Reply-To: <317805.rc1666475689@nixpkgs.nixlore.dev>
References: <317805@nixpkgs.nixlore.dev> <317805.rc1666475689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317805#discussion_r1684796050
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
> @@ -2,16 +2,16 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "leftwm";
> -    repo = pname;
> -    rev = "7f2292f91f31d14a30d49372198c0e7cbe183223";
> -    sha256 = "sha256-tYT1eT7Rbs/6zZcl9eWsOA651dUGoXc7eRtVK8fn610=";
> +    repo = "leftwm-theme";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-tYT1eT7Rbs/6zZcl9eWsOA651dUGoXc7eRtVK8fn610=";

Wow, I was not able to replicate this using `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}' --check` until I specifically removed the previous hash, gave no error before. Fixing now!
