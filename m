From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-inspect: init at 0.1.0
Date: Fri, 12 Apr 2024 05:08:10 +0000
Message-ID: <303512.rc1562018791@nixpkgs.nixlore.dev>
In-Reply-To: <303512.patch.d00e7644c3e4@nixpkgs.nixlore.dev>
References: <303512@nixpkgs.nixlore.dev> <303512.patch.d00e7644c3e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303512#discussion_r1562018791
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    buildInputs = [workerPackage];
> +
> +    postPatch = ''
> +      substituteInPlace src/workers.rs \
> +        --replace 'env!("WORKER_BINARY_PATH")' '"${workerPackage}/bin/nix-inspect"'
> +    '';
> +
> +    meta = with lib; {

mainProgram should be set
