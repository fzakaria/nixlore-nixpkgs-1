From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] angular-language-server: init at 18.2.0
Date: Fri, 18 Oct 2024 11:56:56 +0000
Message-ID: <349521.rc1806376007@nixpkgs.nixlore.dev>
In-Reply-To: <349521.patch.b1a395d84f0e@nixpkgs.nixlore.dev>
References: <349521@nixpkgs.nixlore.dev> <349521.patch.b1a395d84f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349521#discussion_r1806376007
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  yarnBuildScript = "compile";
> +
> +  installPhase = ''
> +    install -Dm755 bazel-bin/vsix_sandbox/server/bin/ngserver $out/bin/ngserver
> +    install -Dm755 bazel-bin/vsix_sandbox/server/index.js $out/index.js
> +    cp -r bazel-bin/vsix_sandbox/node_modules $out/node_modules
> +  '';

Missing post/pre install hooks?
