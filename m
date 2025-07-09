From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somo: init at 1.1.0
Date: Wed, 09 Jul 2025 13:52:10 +0000
Message-ID: <423741.rc2195096595@nixpkgs.nixlore.dev>
In-Reply-To: <423741.rc2194995706@nixpkgs.nixlore.dev>
References: <423741@nixpkgs.nixlore.dev> <423741.rc2194995706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2195096595
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --fish <("$out/bin/somo" generate-completions fish)
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/somo";

>https://github.com/NixOS/nixpkgs/pull/412768 the default has been changed to meta.mainProgram.

Oh, I didn't notice the pull request and discussion. Thank you for sharing them. Then, this line should use the default one.
