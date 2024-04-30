From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerpipe: init at 0.2.0
Date: Tue, 30 Apr 2024 17:27:33 +0000
Message-ID: <307971.rc1585240979@nixpkgs.nixlore.dev>
In-Reply-To: <307971.patch.dd5115d0384f@nixpkgs.nixlore.dev>
References: <307971@nixpkgs.nixlore.dev> <307971.patch.dd5115d0384f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307971#discussion_r1585240979
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerpipe/package.nix b/pkgs/by-name/po/powerpipe/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/powerpipe \
> +      --set-default POWERPIPE_UPDATE_CHECK false \
> +      --set-default POWERPIPE_TELEMETRY none
> +
> +    INSTALL_DIR=$(mktemp -d)

```suggestion
```

You can remove the INSTALL_DIR line.
It was required for the shell completions of steampipe package.
