From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script: move from ci/labels; allow single PR testing and non-dry mode
Date: Sun, 13 Jul 2025 21:32:58 +0000
Message-ID: <424872.rc2203530070@nixpkgs.nixlore.dev>
In-Reply-To: <424872.patch.d71b8c3680b5@nixpkgs.nixlore.dev>
References: <424872@nixpkgs.nixlore.dev> <424872.patch.d71b8c3680b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424872#discussion_r2203530070
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/run b/ci/github-script/run
> @@ -0,0 +1,67 @@
> [...]
> +
> +program
> +  .command('labels')
> +  .description('Manage labels on pull requests.')
> +  .argument('<owner>', 'Owner of the GitHub repository to label (Example: NixOS)')
> +  .argument('<repo>', 'Name of the GitHub repository to label (Example: nixpkgs)')
> +  .argument('[pr]', 'Number of the Pull Request to label')
> +  .option('--no-dry', 'Make actual modifications', true)

```suggestion
  .option('--no-dry', 'Make actual modifications')
```

Looking at `--no-sauce` and `options.sauce` in https://github.com/tj/commander.js/blob/-/examples/options-negatable.js I don't think we need the default value here?

Also covered in https://www.npmjs.com/package/commander#options

> You can define a boolean option long name with a leading `no-` to set the option value to false when used. Defined alone this also makes the option true by default.
