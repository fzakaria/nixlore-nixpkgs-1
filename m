From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 07:42:22 +0000
Message-ID: <290706.rc1508608590@nixpkgs.nixlore.dev>
In-Reply-To: <290706.patch.4a4071eaeb1f@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.patch.4a4071eaeb1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1508608590
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiler-explorer/package.nix b/pkgs/by-name/co/compiler-explorer/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    npm install --no-audit --ignore-scripts --production
> +    #rm -rf node_modules/.cache/ node_modules/monaco-editor/
> +    #find node_modules -name \*.ts -delete
> +
> +    # Output some magic for GH to set the branch name and release name
> +
> +    # Run to make sure we haven't just made something that won't work
> +    node --no-warnings=ExperimentalWarning --loader ts-node/esm ./app.js --version --dist

passthru.tests is a better place for this (see testers.testVersion)
