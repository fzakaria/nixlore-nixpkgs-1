From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Mon, 17 Mar 2025 11:41:53 +0000
Message-ID: <389585.rc1998553327@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1998553327
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,263 @@
> [...]
> +                f"vsce show {extension_id} --json"
> +            )
> +            return json.loads(extension_data_json)
> +        except json.JSONDecodeError:
> +            print(
> +                f"Error: Extension '{extension_id}' not found in the VSCode Marketplace.",
> +                file=sys.stderr,
> +            )

I would expect there could be other issues, a more generic error message might be better.
```suggestion
            print(
                f"Error: Couldn’t decode JSON response from VSCode marketplace; maybe the extension is not available?",
                file=sys.stderr,
            )
```
