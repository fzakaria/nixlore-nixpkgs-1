From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: init at 2.18
Date: Mon, 19 Aug 2024 23:21:14 +0000
Message-ID: <331526.rc1722500760@nixpkgs.nixlore.dev>
In-Reply-To: <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
References: <331526@nixpkgs.nixlore.dev> <331526.patch.1a3888a088a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331526#discussion_r1722500760
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      }
> +
> +  '';
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Script to manage and optimize Star Citizen on Linux";
> +    homepage = "https://github.com/starcitizen-lug/lug-helper";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Only;
    mainProgram = "lug-helper";
```
Sorry I missed this previously but we can add a `mainProgram` so it works with `nix run nixpkgs#lug-helper`
