From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/labels: init from workflows/labels
Date: Tue, 08 Jul 2025 12:18:09 +0000
Message-ID: <423304.rc2192354105@nixpkgs.nixlore.dev>
In-Reply-To: <423304.patch.dd8357185a38@nixpkgs.nixlore.dev>
References: <423304@nixpkgs.nixlore.dev> <423304.patch.dd8357185a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423304#discussion_r2192354105
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/labels/run.js b/ci/labels/run.js
> @@ -0,0 +1,45 @@
> [...]
> +import { tmpdir } from 'node:os'
> +import { join } from 'node:path'
> +import { getOctokit } from '@actions/github'
> +import labels from './labels.cjs'
> +
> +if (process.argv.length !== 4)
> +  throw new Error('Call this with exactly two arguments: ./run.js OWNER REPO')
> +const [, , owner, repo] = process.argv

Would there be value in a future PR adding a `--no-dry` option (or similar)?
