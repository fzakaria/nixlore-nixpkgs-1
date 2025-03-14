From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 14 Mar 2025 05:34:32 +0000
Message-ID: <389585.rc1994862841@nixpkgs.nixlore.dev>
In-Reply-To: <389585.r2684331201@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.r2684331201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1994862841
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update-script/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update-script/vscode_extensions_update.py
> @@ -0,0 +1,361 @@
> [...]
> +                engine_version = prop.get("value")
> +                break
> +        if engine_version:
> +            print(
> +                f"Testing extension version: {candidate_version} with VSCode {vscode_version} (constraint: {engine_version})"
> +            )
> +            semver_check_command = f"semver {vscode_version} -r '{engine_version}'"
> +            semver_check = subprocess.run(

Use the function run_command ?
