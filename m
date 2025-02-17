From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pex: 2.29.0 -> 2.33.1
Date: Mon, 17 Feb 2025 14:14:04 +0000
Message-ID: <382697.rc1958309880@nixpkgs.nixlore.dev>
In-Reply-To: <382697.rc1958084661@nixpkgs.nixlore.dev>
References: <382697@nixpkgs.nixlore.dev> <382697.rc1958084661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382697#discussion_r1958309880
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -2,25 +2,56 @@
> [...]
> +    cp ${uv-trampoline.x86_64-gui} pex/windows/stubs/uv-trampoline-x86_64-gui.exe
> +    cp ${uv-trampoline.x86_64-console} pex/windows/stubs/uv-trampoline-x86_64-console.exe
> +  '';
> +
> +  build-system = [ setuptools ];
>  
> -  # A few more dependencies I don't want to handle right now...
> +  # Module has no tests

Even with python-xdist, running these tests takes a very long time; with 8 processes and 30m passed, the tests aren't beyond 50% completion. At this point, I recommend retaining `doCheck = false`
