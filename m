From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 14 Mar 2025 05:36:05 +0000
Message-ID: <389585.rc1994867211@nixpkgs.nixlore.dev>
In-Reply-To: <389585.r2684331201@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.r2684331201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1994867211
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update-script/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update-script/vscode_extensions_update.py
> @@ -0,0 +1,361 @@
> [...]
> +    Returns:
> +        tuple: (version, hash)
> +    """
> +    # Create a temporary directory
> +    ext_tmp = tempfile.mkdtemp(prefix="vscode_ext_")
> +    vsix_zip_path = os.path.join(ext_tmp, f"{extension_publisher}.{extension_name}.zip")
> +    # Construct the download URL
> +    url = (

You can use vsce for this I believe.
