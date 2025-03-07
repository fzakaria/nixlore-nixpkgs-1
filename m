From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-scatter: init at 2.1.2
Date: Fri, 07 Mar 2025 23:39:08 +0000
Message-ID: <387413.rc1985845429@nixpkgs.nixlore.dev>
In-Reply-To: <387413.rc1982437287@nixpkgs.nixlore.dev>
References: <387413@nixpkgs.nixlore.dev> <387413.rc1982437287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387413#discussion_r1985845429
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-scatter/default.nix b/pkgs/development/python-modules/torch-scatter/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ torch ];
> +
> +  pythonImportsCheck = [ "torch_scatter" ];
> +
> +  meta = with lib; {

Yes. Don't remember where to find it. Basically, when you use `with`, you put all of its children into the eval space. `lib` has a lot of child functions and values. This uses more ram and more cpu as Nix has to parse more and check against what is loaded into context
