From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: init at 4.10.0-2.24102.11
Date: Tue, 06 Feb 2024 17:37:09 +0000
Message-ID: <285645.rc1480318416@nixpkgs.nixlore.dev>
In-Reply-To: <285645.rc1480221437@nixpkgs.nixlore.dev>
References: <285645@nixpkgs.nixlore.dev> <285645.rc1480221437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285645#discussion_r1480318416
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +          -p:Deterministic=true \
> +          -p:InformationalVersion=$version \
> +          -p:UseAppHost=true \
> +          -p:PublishTrimmed=false \
> +          -p:PublishReadyToRun=false \
> +          --configuration Release \
> +          --no-self-contained \
> +          --output "$out/lib/$pname" \

Do you recommend to use `roslyn-ls` explicitly?

I used the original `dotnet-install-hook` as a template (it uses `$out/lib/$pname` as well). Additionally `dotnet-fixup-hook` requires the binaries to be in this exact location. Can change it to `roslyn-ls` though if needed, but seems like we rely on `$pname` in other phases as well.
