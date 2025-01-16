From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Thu, 16 Jan 2025 14:13:20 +0000
Message-ID: <361155.rc1918629430@nixpkgs.nixlore.dev>
In-Reply-To: <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1918629430
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  meta = {
> +    description = "A multi-platform app for writing metadata to digital comics";
> +    homepage = "https://github.com/comictagger/comictagger";
> +    changelog = "https://github.com/comictagger/comictagger/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    platforms = with lib.platforms; darwin ++ linux ++ windows;
> +    broken = !stdenvNoCC.isLinux;

```suggestion
    broken = !stdenvNoCC.hostPlatform.isLinux;
```
Please add a comment why it is marked as broken.
