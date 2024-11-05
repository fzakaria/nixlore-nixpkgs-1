From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Tue, 05 Nov 2024 20:59:17 +0000
Message-ID: <350375.rc1829993525@nixpkgs.nixlore.dev>
In-Reply-To: <350375.rc1829991809@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.rc1829991809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r1829993525
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-a80/package.nix b/pkgs/by-name/fl/flashlabel-a80/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir --parents $out/lib/cups/filter
> +    mv {A80,A80H} $out/lib/cups/filter

Yes. I like the idea of adding an assertion that no remain after the move but wasn’t sure if that’s common practice.
