From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow: When using docker and enabling tracing, processes fail within the docker containers due to paths to /nix/store/bash
Date: Tue, 22 Oct 2024 13:42:11 +0000
Message-ID: <350183.c2429326506@nixpkgs.nixlore.dev>
In-Reply-To: <350183@nixpkgs.nixlore.dev>
References: <350183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350183#issuecomment-2429326506
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I updated my nextflow-patch and also created a nixpkgs [branch](https://github.com/rollf/nixpkgs/tree/nextflow-trace) that uses this new version and doesn't need to patch anything anymore. You should be able to run it like so

```
❯ nix run github:rollf/nixpkgs/nextflow-trace#nextflow -- -version

      N E X T F L O W
      version 24.09.2-edge build 5927
      created 14-10-2024 21:22 UTC (23:22 CEST)
      cite doi:10.1038/nbt.3820
      http://nextflow.io
```
(Mind that it's a newer version of nextflow).

Would be great if you could try this out.

I have adapted the NixOS-tests based on your suggestions (see [here](https://github.com/NixOS/nixpkgs/commit/37e6866e1496826d64a394bf41f6b3b6082bca7d)) and they pass.

If we're both satisfied, I'll open a PR upstream as well as for nixpkgs. Let's see whether we can get that integrated into upstream.
