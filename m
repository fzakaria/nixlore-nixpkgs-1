From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taterclient-ddnet: init at 8.6.0
Date: Mon, 14 Oct 2024 20:29:47 +0000
Message-ID: <346206.rc1800055824@nixpkgs.nixlore.dev>
In-Reply-To: <346206.patch.d455bca0cd83@nixpkgs.nixlore.dev>
References: <346206@nixpkgs.nixlore.dev> <346206.patch.d455bca0cd83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346206#discussion_r1800055824
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    homepage = "https://github.com/sjrc6/taterclient-ddnet";
> +    changelog = "https://github.com/sjrc6/taterclient-ddnet/releases";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      melon
> +      theobori
> +    ];
> +    mainProgram = clientExecutable;

```suggestion
    mainProgram = clientExecutable;
    # Tries and fails to load libsteam_api.dylib
    broken = stdenv.hostPlatform.isDarwin;
```
