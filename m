From: "sxmair" <sxmair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Fri, 11 Jul 2025 08:47:24 +0000
Message-ID: <421200.rc2200102632@nixpkgs.nixlore.dev>
In-Reply-To: <421200.rc2200067224@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.rc2200067224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2200102632
X-GitHub-Login: sxmair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  installCheckPhase = ''
> +    echo "Checking installed jib version..."
> +    $out/bin/jib --version
> +    echo "No additional install checks."
> +  '';

Another alternative i found if i were to not specify the installCheckPhase, would be to create another symlink to comply with the jib-cli path.

by adding `ln -s $out/bin/jib $out/bin/jib-cli` right after line 36. 

Do let me know what works best. thank you!
