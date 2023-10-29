From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-update: init
Date: Sun, 29 Oct 2023 18:23:35 +0000
Message-ID: <262156.rc1375490513@nixpkgs.nixlore.dev>
In-Reply-To: <262156.patch.2c0e5f87c536@nixpkgs.nixlore.dev>
References: <262156@nixpkgs.nixlore.dev> <262156.patch.2c0e5f87c536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262156#discussion_r1375490513
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -787,10 +789,17 @@ def update_plugins(editor: Editor, args):
> [...]
> +            repo = git.Repo(os.getcwd())
> +            updated = date.today().strftime('%m-%d-%Y')
> +            print(args.outfile)
> +            commit(repo,
> +                   f"{editor.attr_path}: updated the {updated}", [args.outfile]
> +                   )
> +        except git.InvalidGitRepositoryError as e:
> +            print("Not in a git repository:", e)

quibble:

```suggestion
            print(f"Not in a git repository: {e}", file=sys.stderr)
```
