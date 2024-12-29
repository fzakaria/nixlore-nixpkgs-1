From: "smissingham" <smissingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: init at 3.0.41
Date: Sun, 29 Dec 2024 04:20:58 +0000
Message-ID: <368948.c2564607769@nixpkgs.nixlore.dev>
In-Reply-To: <368948@nixpkgs.nixlore.dev>
References: <368948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368948#issuecomment-2564607769
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @donovanglover 

I burned a day trying to get the `buildNpmPackage` function to work but am stuck getting a **ENOTCACHED** npm error.

Think you could take a look and provide pointers? This is a bit beyond my current abilities.

[Here's my current best effort](https://github.com/smissingham/nixpkgs/blob/buildnpm/pkgs/by-name/fi/filen-desktop/package.nix)

Below is the build error I can't get past
```
> npm error code 1
> npm error `npm ci --ignore-scripts` failed
> npm error command bash -c npm ci --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}" || [ -n "$forceGitDeps" ]
> npm error npm error code ENOTCACHED
> npm error npm error request to https://registry.npmjs.org/yocto-queue failed: cache mode is 'only-if-cached' but no cached response is available.
> npm error npm error A complete log of this run can be found in: /build/cache/_logs/2024-12-29T04_18_53_104Z-debug-0.log
> npm error A complete log of this run can be found in: /build/cache/_logs/2024-12-29T04_18_49_368Z-debug-0.log
>
> ERROR: npm failed to install dependencies
>
> Here are a few things you can try, depending on the error:
> 1. Set `makeCacheWritable = true`
>   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
> 2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
