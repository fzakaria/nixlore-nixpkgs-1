From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Fri, 14 Jun 2024 16:16:03 +0000
Message-ID: <319053.rc1640047660@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1639803590@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1639803590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1640047660
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr/default.nix b/pkgs/development/python-modules/rapidocr/default.nix
> @@ -0,0 +1,158 @@
> +backendId:

Honestly the approach showed above isn't very DRY and requires a lot of duplicated code, or sourcing code from one place only to change it later. Since 95% of the derivation is exactly the same across all backends, I find that approach adds a needless burden on maintainers who have to make changes to all three runtimes once upstream changes something.
