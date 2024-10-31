From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scienceplots: init at 2.1.1
Date: Thu, 31 Oct 2024 16:21:41 +0000
Message-ID: <318346.rc1824774956@nixpkgs.nixlore.dev>
In-Reply-To: <318346.rc1824540079@nixpkgs.nixlore.dev>
References: <318346@nixpkgs.nixlore.dev> <318346.rc1824540079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318346#discussion_r1824774956
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scienceplots/default.nix b/pkgs/development/python-modules/scienceplots/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ matplotlib ];
> +
> +  pythonImportsCheck = [ "scienceplots" ];
> +

The compile time may not change, but just adding this one line saves us from having to check for the existence of a test. This is a manual task that can happen many times, so it saves an incredible amount of time :)
