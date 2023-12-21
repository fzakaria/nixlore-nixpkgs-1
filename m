From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: assert that only one of the *Support arguments is true
Date: Thu, 21 Dec 2023 19:55:00 +0000
Message-ID: <275807.rc1434447351@nixpkgs.nixlore.dev>
In-Reply-To: <275807.rc1434263390@nixpkgs.nixlore.dev>
References: <275807@nixpkgs.nixlore.dev> <275807.rc1434263390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275807#discussion_r1434447351
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -22,6 +22,11 @@
>  , pkg-config
>  }:
>  
> +let f = a: if a then 1 else 0;
> +in assert lib.assertMsg
> +  (f openclSupport + f openblasSupport + f rocmSupport == 1)

Even better! Updated my PR
