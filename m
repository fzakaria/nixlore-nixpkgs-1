From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Sat, 21 Jun 2025 15:18:32 +0000
Message-ID: <417630.rc2160062889@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2158408407@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2158408407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2160062889
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  gradleBuildTask = "installDist";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib}
> +
> +    cp -r build/install/structurizr-cli $out/lib/structurizr-cli

> I found the loop a bit complicated to understand as it is

Yes, I would agree with that, I personally also preferred the simple copy command. I did look into some kind of `install` command with a directory, but for some reason, that didn't work (the local build failed).

Do you have an alternative perhaps?
