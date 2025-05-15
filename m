From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcget: use cargo-tauri.hook
Date: Thu, 15 May 2025 10:53:30 +0000
Message-ID: <407144.rc2090896215@nixpkgs.nixlore.dev>
In-Reply-To: <407144.rc2090569380@nixpkgs.nixlore.dev>
References: <407144@nixpkgs.nixlore.dev> <407144.rc2090569380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407144#discussion_r2090896215
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
> @@ -1,69 +1,73 @@
> [...]
>    pname = "lrcget";
>    version = "0.9.3";
>  
>    src = fetchFromGitHub {
>      owner = "tranxuanthang";
>      repo = "lrcget";
> -    rev = "${version}";
> +    tag = version;

One advantage is that it only works with tags and not branches/revisions. (There were some cases where those were conflicting, though it's pretty rare)
(It's equivalent to doing `rev = "refs/tags/${tag}"`
