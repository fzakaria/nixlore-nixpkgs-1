From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.openai-triton
Date: Sat, 13 Apr 2024 08:23:50 +0000
Message-ID: <303759.c2053570840@nixpkgs.nixlore.dev>
In-Reply-To: <303759@nixpkgs.nixlore.dev>
References: <303759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303759#issuecomment-2053570840
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For triton specifically, consider opening a PR setting `MAX_JOBS`: I suppose it's technically a "bug" that the derivation doesn't currently respect `NIX_BUILD_CORES`.

> MAX_JOBS=4 is an appropriate amount of jobs

I suppose it wouldn't hurt much to do something like

```
MAX_JOBS="$NIX_BUILD_CORES"
if (( $MAX_JOBS > 4 )); then
  MAX_JOBS=4
fi
export MAX_JOBS
```

But also let's not unless we find issues with `NIX_BUILD_CORES`.


Also, thanks for the research you've done
