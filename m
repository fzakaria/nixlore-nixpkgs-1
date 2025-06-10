From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Tue, 10 Jun 2025 07:50:33 +0000
Message-ID: <262427.rc2137167775@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2130047977@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2130047977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2137167775
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      # Required to prevent "ng build" from failing due to
> +      # prompting user for autocompletion
> +      export CI=true
> +    '';
> +
> +  # On darwin, the build failed because openpty() is not declared
> +  # Uses the prebuild version of @homebridge/node-pty-prebuilt-multiarch instead
> +  makeCacheWritable = pkgs.stdenv.hostPlatform.isDarwin;

Discussed this PR in the nix macos matrix channel.  @reckenrode mentioned that according to the docs `makeCacheWriteable` is needed when npm tries to write to the cache directory. If this is the case then there might not be a way around this.
