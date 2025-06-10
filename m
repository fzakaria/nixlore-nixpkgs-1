From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yascreen: 1.86 -> 2.06
Date: Tue, 10 Jun 2025 13:14:41 +0000
Message-ID: <414129.rc2137875620@nixpkgs.nixlore.dev>
In-Reply-To: <414129.rc2137874164@nixpkgs.nixlore.dev>
References: <414129@nixpkgs.nixlore.dev> <414129.rc2137874164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414129#discussion_r2137875620
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yascreen/package.nix b/pkgs/by-name/ya/yascreen/package.nix
> @@ -3,35 +3,29 @@
> [...]
>  
> -  patches = [
> -    (fetchpatch {
> -      url = "https://github.com/bbonev/yascreen/commit/a30b8fce66a3db9f1194fede30a48424ed3d696b.patch";
> -      sha256 = "sha256-Bnaf3OVMlqyYMdGsJ6fF3oYsWT01FcjuRzxi6xfbnZg=";
> -    })
> -  ];
> +  makeFlags = [ "PREFIX=$(out)" ];

(The shell escaping is not happening yet, but be careful)
