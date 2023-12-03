From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Sun, 03 Dec 2023 11:57:03 +0000
Message-ID: <271392.rc1413064035@nixpkgs.nixlore.dev>
In-Reply-To: <271392.rc1412847105@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.rc1412847105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1413064035
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp -a "$src/." "$out"
> +    rm devcontainer.js
> +  '';
> +
> +  postFixup = ''
> +    cat <<EOF > $out/bin/devcontainer
> +    #!${nodejs_18}/bin/node
> +      require('$out/dist/spec-node/devContainersSpecCLI');

Shouldn't we use `makeBinaryWrapper` in here?
