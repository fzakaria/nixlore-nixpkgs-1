From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Sun, 22 Jun 2025 12:22:47 +0000
Message-ID: <417630.rc2160322440@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2158408407@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2158408407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2160322440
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

Changed it back to copying the full folder.

Generally, I can the value of explicitly listing the files though. At some point I did try to get a list of all the `.jar` files and only `install` those, but that also didn't work (I couldn't get it to work at least).

Is this solution better then again?
