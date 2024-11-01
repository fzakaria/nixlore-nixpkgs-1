From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Fri, 01 Nov 2024 10:59:53 +0000
Message-ID: <350751.c2451694149@nixpkgs.nixlore.dev>
In-Reply-To: <350751@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#issuecomment-2451694149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the surprising hash change you experienced, I just wanted to report that I checked:

```
nix build -Lf. {astro,bash}-language-server.pnpmDeps --rebuild --keep-going
```

And they didn't report a change of hash.. Not sure why that happened to you. It could be that in a manner unrelated to the workspace change that package's `pnpmDeps` is not very reproducible.
