From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: use . instead of glob pattern for copying source
Date: Sun, 18 May 2025 01:10:59 +0000
Message-ID: <408195.c2888689560@nixpkgs.nixlore.dev>
In-Reply-To: <408195@nixpkgs.nixlore.dev>
References: <408195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408195#issuecomment-2888689560
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn’t we remove the mkdir and use this instead?
> 
> ```
> cp -r "$src” "$out/src"
> ```

If we assume that under no circumstance will `$out/src` exist already, then it's fine.

But if it does happen to exist, the `cp` will place it inside of it: `$out/src/the-name-of-the-src-directory`
