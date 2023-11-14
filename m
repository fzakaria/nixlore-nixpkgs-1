From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 14 Nov 2023 15:39:46 +0000
Message-ID: <267461.rc1392803948@nixpkgs.nixlore.dev>
In-Reply-To: <267461.r1730032574@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.r1730032574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1392803948
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  doCheck = false;
> +
> +  patches = [ ./changes.patch ];
> +
> +  postInstall = ''
> +    cat > $out/bin/marcel-start <<EOF
> +    #!/usr/bin/env sh

shouldn't assume that `/usr/bin/env` exists nor that `sh` is on path
