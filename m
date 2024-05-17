From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twm: 0.9.0 -> 0.9.1, add updateScript
Date: Fri, 17 May 2024 12:31:10 +0000
Message-ID: <312304.rc1604919699@nixpkgs.nixlore.dev>
In-Reply-To: <312304.patch.73861211016f@nixpkgs.nixlore.dev>
References: <312304@nixpkgs.nixlore.dev> <312304.patch.73861211016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312304#discussion_r1604919699
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/twm/default.nix b/pkgs/tools/misc/twm/default.nix
> @@ -5,30 +5,33 @@
> [...]
> -  meta = with lib; {
> -    description = "A customizable workspace manager for tmux";
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Customizable workspace manager for tmux";
>      homepage = "https://github.com/vinnymeller/twm";
>      changelog = "https://github.com/vinnymeller/twm/releases/tag/v${version}";

Hint:
```suggestion
    changelog = "https://github.com/vinnymeller/twm/releases/tag/${src.rev}";
```

Because sometimes the upstream changes versioning scheme.
Also it works when we use a release without its git tag.
