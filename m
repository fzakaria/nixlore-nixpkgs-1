From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Tue, 28 May 2024 12:11:15 +0000
Message-ID: <314450.rc1617133115@nixpkgs.nixlore.dev>
In-Reply-To: <314450.patch.55291de14661@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.patch.55291de14661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1617133115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    python311Packages.wrapPython
> +  ];
> +
> +  pythonInputs = builtins.attrValues { inherit (python311Packages) tkinter customtkinter packaging; };

Does this exactly need to be python311? If not python3 should be just used
