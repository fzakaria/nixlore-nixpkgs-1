From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bicep-lsp: init 0.34.44
Date: Mon, 14 Apr 2025 19:28:47 +0000
Message-ID: <397765.rc2042809159@nixpkgs.nixlore.dev>
In-Reply-To: <397765.patch.4beebdd82052@nixpkgs.nixlore.dev>
References: <397765@nixpkgs.nixlore.dev> <397765.patch.4beebdd82052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397765#discussion_r2042809159
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicep-lsp/package.nix b/pkgs/by-name/bi/bicep-lsp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    changelog = "https://github.com/Azure/bicep/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ] ++ lib.teams.stridtech.members;
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

```suggestion
    platforms = lib.platforms.all;
    badPlatforms = [ "aarch64-linux" ];
```
Looks like aarch64-linux is a build target upstream, so it is a supported platform  https://github.com/Azure/bicep/blob/5273daf6f962dcd5299ee2623ae4edea802fe3c8/.github/workflows/build.yml#L34-L40

Would rather just mark it as a badPlatform on our end, atm.
