From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: compile with harfbuzz
Date: Thu, 25 Jan 2024 09:05:49 +0000
Message-ID: <283527.c1909704373@nixpkgs.nixlore.dev>
In-Reply-To: <283527@nixpkgs.nixlore.dev>
References: <283527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283527#issuecomment-1909704373
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the closure size increase like for headless?

This is done on `master` as I don't want rebuild the world, but it should be the same.

With Harfbuzz:
```
$ nix path-info --closure-size --human-readable .#ffmpeg-headless.bin
/nix/store/a455w70vyi1cqyczf515da8r0ndxgf46-ffmpeg-headless-6.1-bin	 186.3M
```

Without Harfbuz:
```
$ nix path-info --closure-size --human-readable .#ffmpeg-headless.bin
/nix/store/lfbhdpkymh9vi760flify9w03gpz8x4b-ffmpeg-headless-6.1-bin	 186.2M
```

That's huge, I'm not sure the cache can hold that much data /s
