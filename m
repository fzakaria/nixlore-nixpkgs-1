From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnotifier: init at 2024.2.0
Date: Mon, 15 Jul 2024 23:35:48 +0000
Message-ID: <318358.rc1678504920@nixpkgs.nixlore.dev>
In-Reply-To: <318358.patch.f0868e8ffb0f@nixpkgs.nixlore.dev>
References: <318358@nixpkgs.nixlore.dev> <318358.patch.f0868e8ffb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318358#discussion_r1678504920
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsnotifier/package.nix b/pkgs/by-name/fs/fsnotifier/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "intellij-community";
> +    rev = "0f6d9ccb67b8fcad0d802cd76209d503c4ed66a6";
> +    sha256 = "3TAiVvKi50JQRrVG6J7LUJKTiuOTDyKt4DhoA1QmbrM=";
> +    sparseCheckout = [ "native/fsNotifier/linux" ];
> +  };
> +
> +  # fix for hard-links in nix-store, https://github.com/JetBrains/intellij-community/pull/2171
> +  patches = [ ./fsnotifier.patch ];

This is a large patch to include without mentioning in the package description. Maybe it can be put behind an overridable flag?
