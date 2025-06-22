From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Sun, 22 Jun 2025 22:03:22 +0000
Message-ID: <417076.rc2160505687@nixpkgs.nixlore.dev>
In-Reply-To: <417076.rc2155494797@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.rc2155494797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2160505687
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-xml-rpc-re/default.nix b/pkgs/development/python-modules/flask-xml-rpc-re/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    nose2
> +  ];
> +
> +  checkPhase = ''
> +    nose2 -v
> +  '';

Fixed (also this should be preInstallCheck/postInstallCheck, since Python modules run checkPhase as installCheckPhase, which I should be overriding instead of checkPhase anyway).
