From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azote: init at 1.12.9
Date: Wed, 29 May 2024 05:00:05 +0000
Message-ID: <315453.rc1618180066@nixpkgs.nixlore.dev>
In-Reply-To: <315453.rc1618081015@nixpkgs.nixlore.dev>
References: <315453@nixpkgs.nixlore.dev> <315453.rc1618081015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315453#discussion_r1618180066
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azote/package.nix b/pkgs/by-name/az/azote/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  buildInputs = [
> +    gtk3
> +    libappindicator-gtk3
> +  ];
> +
> +  prePatch =
> +    # FIXME: not replacing full lines due to escaping issues

But you shouldn't need to be patching it like this unless it uses a full path. You're wrapping it and you change `$PATH` so this shouldn't even be required.
