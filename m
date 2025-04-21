From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Mon, 21 Apr 2025 23:48:56 +0000
Message-ID: <399404.rc2053121728@nixpkgs.nixlore.dev>
In-Reply-To: <399404.patch.208d7865152c@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev> <399404.patch.208d7865152c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#discussion_r2053121728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/berry-4-offline.patch b/pkgs/by-name/ya/yarn-berry/fetcher/berry-4-offline.patch
> @@ -0,0 +1,86 @@
> [...]
> +@@ -287,9 +287,9 @@ export async function prepareExternalProject(cwd: PortablePath, outputPath: Port
> +             // Run an install; we can't avoid it unless we inspect the
> +             // package.json, which I don't want to do to keep the codebase
> +             // clean (even if it has a slight perf cost when cloning v1 repos)
> +-            const install = await execUtils.pipevp(`yarn`, [`install`], {cwd, env, stdin, stdout, stderr, end: execUtils.EndStrategy.ErrorCode});
> +-            if (install.code !== 0)
> +-              return install.code;
> ++            //const install = await execUtils.pipevp(`yarn`, [`install`], {cwd, env, stdin, stdout, stderr, end: execUtils.EndStrategy.ErrorCode});

It is probably easier to maintain for the future, if we delete the code instead of just commenting it.
