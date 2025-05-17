From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memray: cleanup, unskip working tests
Date: Sat, 17 May 2025 21:47:57 +0000
Message-ID: <408106.rc2094216459@nixpkgs.nixlore.dev>
In-Reply-To: <408106.patch.0a7148859b53@nixpkgs.nixlore.dev>
References: <408106@nixpkgs.nixlore.dev> <408106.patch.0a7148859b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408106#discussion_r2094216459
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memray/package.nix b/pkgs/by-name/me/memray/package.nix
> @@ -63,19 +63,14 @@ python3Packages.buildPythonApplication rec {
> [...]
> +  meta = {
>      description = "Memory profiler for Python";
>      homepage = "https://bloomberg.github.io/memray/";
> -    changelog = "https://github.com/bloomberg/memray/releases/tag/${src.tag}";
> -    license = licenses.asl20;
> -    maintainers = with maintainers; [ fab ];
> -    platforms = platforms.linux;
> +    changelog = "https://github.com/bloomberg/memray/releases/tag/v${version}";

We should stick to `${src.tag}` here.
