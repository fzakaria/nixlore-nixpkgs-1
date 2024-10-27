From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Sun, 27 Oct 2024 22:42:08 +0000
Message-ID: <351767.c2440202231@nixpkgs.nixlore.dev>
In-Reply-To: <351767@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#issuecomment-2440202231
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki: here's the diff we worked on today. As I was preparing the commit I noticed some elm packages have already been ported to buildNpmPackage, so I have re-written our stuff to look like the existing packages. Funnily enough, now I get a different error: 

```
error: builder for '/nix/store/n04nqsnyr1qmz37475bz4hxlmwqgvd5m-elm-review-2.12.0.drv' failed with exit code 1;
       last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ry807l4bg0s77ymsx01baw7rqvi6d2bc-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /private/tmp/nix-build-elm-review-2.12.0.drv-0/source/package-lock.json and /nix/store/agijrxfmrmqcasr4aydq46m53cnqg3bs-elm-review-2.12.0-npm-deps/package-lock.json
       > \Installing dependencies
       > npm error code EJSONPARSE
       > npm error path /private/tmp/nix-build-elm-review-2.12.0.drv-0/source/package.json
       > npm error JSON.parse Expected double-quoted property name in JSON at position 879 while parsing near ".../run.sh record)\",\n  },\n  \"repository\": {..."
       > npm error JSON.parse Failed to parse JSON data.
       > npm error JSON.parse Note: package.json must be actual JSON, not just JavaScript.
```

Which is strange, as I don't see what the problem is with `package.json`, neither does my JSON validator.
