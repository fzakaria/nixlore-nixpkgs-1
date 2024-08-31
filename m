From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sat, 31 Aug 2024 21:47:00 +0000
Message-ID: <328544.rc1739924136@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1739920720@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1739920720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1739924136
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -0,0 +1,68 @@
> [...]
> +        --non-interactive \
> +        --offline
> +
> +    mkdir -p "$packageOut"
> +    tar -xzf "$TMPDIR/$packageName.dist.tgz" \
> +        -C "$packageOut" \
> +        --strip-components 1 \
> +        package/

No, this is installing only the package's files, `cp -r node_modules` is installing only the package's dependencies.

Here's an example of the contents of the dist file for `blade-formatter`, note the absence of `node_modules`:

Details
<pre>
`
$ tar tf blade-formatter.dist.tgz
package
package/CHANGELOG.md
package/LICENSE
package/README.md
package/bin
package/dist
package/package.json
package/src
package/syntaxes
package/bin/blade-formatter.cjs
package/bin/blade-formatter.js
package/dist/types
package/src/cli.ts
package/src/comment.ts
package/src/constants.ts
package/src/errors
package/src/formatter.ts
package/src/indent.ts
package/src/main.ts
package/src/regex.ts
package/src/runtimeConfig.ts
package/src/space.ts
package/src/util.ts
package/src/vsctm.ts
package/syntaxes/blade.tmLanguage.json
package/dist/types/comment.d.ts
package/dist/types/constants.d.ts
package/dist/types/errors
package/dist/types/formatter.d.ts
package/dist/types/indent.d.ts
package/dist/types/main.d.ts
package/dist/types/regex.d.ts
package/dist/types/runtimeConfig.d.ts
package/dist/types/space.d.ts
package/dist/types/util.d.ts
package/dist/types/vsctm.d.ts
package/src/errors/formatError.ts
package/dist/types/errors/formatError.d.ts
`
</pre>

This retains the same functionality of [these lines](https://github.com/NixOS/nixpkgs/blob/5154507a1b18ae480339201b8f55b145fd52a0f0/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh#L10-L15) from npmInstallHook, but translated to `yarn`.

The problem is that `yarn pack` lacks the `--dry-run` flag, in fact the only flag that it supports is `--filename`: https://classic.yarnpkg.com/en/docs/cli/pack

The `--dry-run` flag does exist, but only in yarn v3+: https://v3.yarnpkg.com/cli/pack

It would be nice to tackle is v3 support too some time: https://github.com/NixOS/nixpkgs/pull/337545/files#diff-1fc5bfea9a2e2f459eb9ad2823a7f1048e5c71e444df55cc774ea114ea5dec23
