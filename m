From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerotierone: fix build on macOS
Date: Tue, 11 Feb 2025 04:12:51 +0000
Message-ID: <380892.rc1950206625@nixpkgs.nixlore.dev>
In-Reply-To: <380892.rc1949493270@nixpkgs.nixlore.dev>
References: <380892@nixpkgs.nixlore.dev> <380892.rc1949493270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380892#discussion_r1950206625
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotierone/package.nix b/pkgs/by-name/ze/zerotierone/package.nix
> @@ -18,45 +18,48 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "zerotier";
>      repo = "ZeroTierOne";
> -    rev = version;
> -    hash = "sha256-YWcqALUB3ZEukL4er2FKcyNdEbuaf//QU5hRbKAfxDA=";
> +    # https://github.com/zerotier/ZeroTierOne/archive/1.14.2.tar.gz returns
> +    # the given path has multiple possibilities: #<Git::Ref:0x00007f07d119ed00>, #<Git::Ref:0x00007f07d1194800>
> +    rev = "tags/${version}";

Fixed 👍
