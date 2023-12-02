From: "mr360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Sat, 02 Dec 2023 20:45:51 +0000
Message-ID: <271392.rc1412869120@nixpkgs.nixlore.dev>
In-Reply-To: <271392.rc1412847126@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.rc1412847126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1412869120
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -a "$src/." "$out"
> +    rm devcontainer.js
> +  '';
> +
> +  postFixup = ''
> +    cat <<EOF > $out/bin/devcontainer
> +    #!${nodejs_18}/bin/node

I'm going to keep it as is because the format matches the existing format of .js npm packages & logically it makes sense that we are using the nix/store pathed nodejs to execute /bin/node.
