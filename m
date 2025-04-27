From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smctemp: init at 0.6.0
Date: Sun, 27 Apr 2025 09:47:49 +0000
Message-ID: <394206.rc2062579218@nixpkgs.nixlore.dev>
In-Reply-To: <394206.patch.6754257b0a35@nixpkgs.nixlore.dev>
References: <394206@nixpkgs.nixlore.dev> <394206.patch.6754257b0a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394206#discussion_r2062579218
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smctemp/package.nix b/pkgs/by-name/sm/smctemp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    description = "CLI tool to print CPU and GPU temperature on macOS";
> +    homepage = "https://github.com/narugit/smctemp";
> +    license = licenses.gpl2;
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ ivankovnatsky ];
> +    mainProgram = "smctemp";
> +  };

`with lib;` should be reduced to a single expressions:
```suggestion
  meta = {
    description = "CLI tool to print CPU and GPU temperature on macOS";
    homepage = "https://github.com/narugit/smctemp";
    license = lib.licenses.gpl2;
    platforms = lib.platforms.darwin;
    maintainers = with lib.maintainers; [ ivankovnatsky ];
    mainProgram = "smctemp";
  };
```
- #208242
