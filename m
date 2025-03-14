From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 14 Mar 2025 05:37:13 +0000
Message-ID: <389585.rc1994869721@nixpkgs.nixlore.dev>
In-Reply-To: <389585.r2684331201@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.r2684331201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1994869721
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update-script/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update-script/vscode_extensions_update.py
> @@ -0,0 +1,361 @@
> [...]
> +                package_data = json.load(package_json_file)
> +                vsix_version = package_data.get("version", "unknown")
> +    except Exception as e:
> +        print(f"Error extracting version from VSIX package: {e}", file=sys.stderr)
> +        sys.exit(1)
> +    # Compute the file hash using nix
> +    try:
> +        zip_hash = subprocess.run(

Use run_command ?
