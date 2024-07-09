From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avbroot: init at 3.4.0
Date: Tue, 09 Jul 2024 20:58:15 +0000
Message-ID: <325931.rc1671232375@nixpkgs.nixlore.dev>
In-Reply-To: <325931.patch.a23581706b0b@nixpkgs.nixlore.dev>
References: <325931@nixpkgs.nixlore.dev> <325931.patch.a23581706b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325931#discussion_r1671232375
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avbroot/package.nix b/pkgs/by-name/av/avbroot/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = with lib; {
> +    description = "Sign (and root) Android A/B OTAs with custom keys while preserving Android Verified Boot";
> +    homepage = "https://github.com/chenxiaolong/avbroot";
> +    changelog = "https://github.com/chenxiaolong/avbroot/blob/${src.rev}/CHANGELOG.md";
> +    license = with licenses; gpl3;

prefer the form:
```suggestion
    license = licenses.gpl3;
```
