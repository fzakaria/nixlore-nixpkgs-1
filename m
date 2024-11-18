From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: use new cargo fetcher
Date: Mon, 18 Nov 2024 06:54:44 +0000
Message-ID: <356862.rc1845976041@nixpkgs.nixlore.dev>
In-Reply-To: <356862@nixpkgs.nixlore.dev>
References: <356862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356862#discussion_r1845976041
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_lavd/default.nix b/pkgs/os-specific/linux/scx/scx_lavd/default.nix
> @@ -8,7 +8,9 @@ mkScxScheduler "rust" {
>    schedulerName = "scx_lavd";
>  
>    cargoRoot = "scheds/rust/scx_lavd";
> -  cargoLock.lockFile = ./Cargo.lock;
> +  useFetchCargoVendor = true;

With scx it doesn't work like that unfortunately, upstream does not have cargo lock commited, and we have to manually create a cargo.lock and put it here ourselves
