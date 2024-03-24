From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Sun, 24 Mar 2024 15:24:54 +0000
Message-ID: <297572.rc1536842498@nixpkgs.nixlore.dev>
In-Reply-To: <297572.rc1536755119@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.rc1536755119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1536842498
X-GitHub-Login: quantenzitrone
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

Let us wonder together
I have no idea, but to me the makeWrapper version looks cleaner.

There is something that lets me write the executable as a nix string and pass it as file,
however, other than a few language specific examples, I couldn't find any documentations on it and I didn't want to dig through the stdenv.mkDerivation code.
