From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Sun, 24 Mar 2024 07:09:53 +0000
Message-ID: <297572.rc1536755119@nixpkgs.nixlore.dev>
In-Reply-To: <297572.patch.3cbd3952c92f@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.patch.3cbd3952c92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1536755119
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-RYJM/wGVWqIRZzHLUtUZ5mKUrUftDVaOwS1f/EpW6Tk=";
> +  };
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    echo "#!/${stdenvNoCC.shell}

I wonder if there is any preference between this and `makeWrapper ... --add-flags ${src} --add-flags run`.
