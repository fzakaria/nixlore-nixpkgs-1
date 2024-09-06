From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.25.0 -> 1.28.0
Date: Fri, 06 Sep 2024 15:04:40 +0000
Message-ID: <339769.c2334260267@nixpkgs.nixlore.dev>
In-Reply-To: <339769@nixpkgs.nixlore.dev>
References: <339769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339769#issuecomment-2334260267
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `buildNpmPackage` only patches shebangs in `node_modules`, but not in `packages/*/node_modules`. `packages/bruno-common/node_modules/.bin/rollup` had `#!/usr/bin/env node` shebang which worked on some machines but not on others.

Manually patching shebangs does the job, the rollup issue is fixed :tada:
