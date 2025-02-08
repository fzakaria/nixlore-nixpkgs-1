From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traderepublic-portfolio-downloader: init at 0.18.0
Date: Sat, 08 Feb 2025 14:27:08 +0000
Message-ID: <379381.rc1947835615@nixpkgs.nixlore.dev>
In-Reply-To: <379381.patch.ca739b571632@nixpkgs.nixlore.dev>
References: <379381@nixpkgs.nixlore.dev> <379381.patch.ca739b571632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379381#discussion_r1947835615
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix b/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "Downloads trade republic portfolio data";
> +    homepage = "https://github.com/dhojayev/traderepublic-portfolio-downloader";
> +    changelog = "https://github.com/dhojayev/traderepublic-portfolio-downloader/releases/tag/v${version}";
> +    license = licenses.gpl3;
> +    mainProgram = "traderepublic-portfolio-downloader";
> +    maintainers = with maintainers; [ seineeloquenz ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Downloads trade republic portfolio data";
    homepage = "https://github.com/dhojayev/traderepublic-portfolio-downloader";
    changelog = "https://github.com/dhojayev/traderepublic-portfolio-downloader/releases/tag/v${version}";
    license = lib.licenses.gpl3;
    mainProgram = "traderepublic-portfolio-downloader";
    maintainers = [ lib.maintainers.seineeloquenz ];
    platforms = lib.platforms.linux;
  };
```
possibly removing `with lib;` here might be an improvement suggestion, see https://github.com/NixOS/nixpkgs/issues/371862
