From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Thu, 05 Jun 2025 18:41:27 +0000
Message-ID: <411350.rc2129796067@nixpkgs.nixlore.dev>
In-Reply-To: <411350.rc2129288326@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev> <411350.rc2129288326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#discussion_r2129796067
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,40 +1,72 @@
> [...]
> +    hash = "sha256-cuddvrksLm65o0y1nXT6tcLubzKgMkqJQF9hZdWgg3Q=";
>    };
>  
> -  patches = [
> -    ./disable-dprint-dstBundler.patch
> -  ];
> +  postPatch = ''
> +    ln -s '${./package-lock.json}' package-lock.json

This is the diff result of GitHub(v5.8.3) and npmjs.
Comparing with package.json, because npmjs tarball does not includes any package-lcok.json

Using jd-diff-patch package.

```diff
@ ["devDependencies","@dprint/typescript"]
- "0.93.4"
+ "0.93.3"
@ ["devDependencies","@eslint/js"]
- "^9.20.0"
+ "^9.17.0"
@ ["devDependencies","@octokit/rest"]
- "^21.1.1"
+ "^21.0.2"
@ ["devDependencies","@types/diff"]
- "^7.0.1"
+ "^5.2.3"
@ ["devDependencies","@typescript-eslint/rule-tester"]
- "^8.24.1"
+ "^8.18.1"
@ ["devDependencies","@typescript-eslint/type-utils"]
- "^8.24.1"
+ "^8.18.1"
@ ["devDependencies","@typescript-eslint/utils"]
- "^8.24.1"
+ "^8.18.1"
@ ["devDependencies","chokidar"]
- "^4.0.3"
+ "^3.6.0"
@ ["devDependencies","diff"]
- "^7.0.0"
+ "^5.2.0"
@ ["devDependencies","dprint"]
- "^0.49.0"
+ "^0.47.6"
@ ["devDependencies","esbuild"]
- "^0.25.0"
+ "^0.24.0"
@ ["devDependencies","eslint"]
- "^9.20.1"
+ "^9.17.0"
@ ["devDependencies","fast-xml-parser"]
- "^4.5.2"
+ "^4.5.1"
@ ["devDependencies","globals"]
- "^15.15.0"
+ "^15.13.0"
@ ["devDependencies","knip"]
- "^5.44.4"
+ "^5.41.0"
@ ["devDependencies","monocart-coverage-reports"]
- "^2.12.1"
+ "^2.11.4"
@ ["devDependencies","picocolors"]
- "^1.1.1"
@ ["devDependencies","playwright"]
- "^1.50.1"
+ "^1.49.1"
@ ["devDependencies","typescript"]
- "^5.7.3"
+ "^5.7.2"
@ ["devDependencies","typescript-eslint"]
- "^8.24.1"
+ "^8.18.1"
@ ["devDependencies","chalk"]
+ "^4.1.2"
@ ["version"]
- "5.9.0"
+ "5.8.3"
@ ["gitHead"]
+ "68cead182cc24afdc3f1ce7c8ff5853aba14b65a"
```

Revisiting the devDependencies, I wonder if many can be removed. However, I nearly gave up when I saw that the TypeScript version itself was different. On the previous patch, I replaced it, but even though the CLI version showed the correct value, the actual TypeScript version was 5.9.

I cannot remember all the blockers because I attempted this one week ago, which is long enough to forget. However, the code at https://github.com/NixOS/nixpkgs/commit/5538cf32c5153ce7a78110489f10bcc20665fbf3 is similar to what I tried.
