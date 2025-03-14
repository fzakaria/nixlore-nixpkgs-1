From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 14 Mar 2025 05:35:12 +0000
Message-ID: <389585.rc1994864492@nixpkgs.nixlore.dev>
In-Reply-To: <389585.r2684331201@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.r2684331201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1994864492
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update-script/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update-script/vscode_extensions_update.py
> @@ -0,0 +1,361 @@
> [...]
> +            semver_check_command = f"semver {vscode_version} -r '{engine_version}'"
> +            semver_check = subprocess.run(
> +                semver_check_command, shell=True, capture_output=True
> +            )
> +            if semver_check.returncode == 0:
> +                print(f"Compatible version found: {candidate_version}")
> +                return candidate_version
> +            else:

This else is obsolete.
