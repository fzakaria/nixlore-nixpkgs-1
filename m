From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: document meta.maintainers usage
Date: Sun, 16 Jun 2024 18:39:48 +0000
Message-ID: <320332.rc1641945850@nixpkgs.nixlore.dev>
In-Reply-To: <320332.rc1641940495@nixpkgs.nixlore.dev>
References: <320332@nixpkgs.nixlore.dev> <320332.rc1641940495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320332#discussion_r1641945850
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -20,6 +20,11 @@
>    - `description` should mention it is a Visual Studio Code extension.
>    - `downloadPage` is the VSCode marketplace URL.
>    - `homepage` is the source-code URL.
> +  - `maintainers`:
> +    - optionally consider adding yourself as maintainer to be notified of updates, breakages and help with upkeep.
> +    - recommended format is a `non-nested with`, such as: `with lib.maintainers; [ your-username ];`.
> +    - use a discrete git commit for adding yourself as a maintainer, such that, you can directly `git revert` the commit without altering the package.
> +    - use as commit message title: `vscode-extensions.publisher.extension_name: add myusername as maintainer`)

> Just seems to be uncommon, as it isn't a requirement for other packages in nixpkgs to do that in a separate commit.

```
   - use a discrete git commit for adding yourself as a maintainer, such that, you can conveniently `git revert` the commit without altering the package.
+      - use as commit message title:
+        > `vscode-extensions.extension-publisher.extension-name: add your-username as maintainer`
```
Drop these lines?
