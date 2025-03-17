From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Mon, 17 Mar 2025 11:45:01 +0000
Message-ID: <389585.rc1998557689@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1998557689
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,263 @@
> [...]
> +        """
> +        Finds the first compatible extension version based on Target Platform and VSCode compatibility.
> +        """
> +        for version_info in extension_versions:
> +            candidate_platform = version_info.get("targetPlatform", "")
> +            if (
> +                target_platform
> +                and candidate_platform

It seems like target_platform here should never be empty or `None`?
```suggestion
            candidate_platform = version_info.get("targetPlatform", None)
            if (
                candidate_platform is not None
```
