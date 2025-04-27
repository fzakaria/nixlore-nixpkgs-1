From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sun, 27 Apr 2025 18:22:11 +0000
Message-ID: <383191.c2833580649@nixpkgs.nixlore.dev>
In-Reply-To: <383191@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#issuecomment-2833580649
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whisperx actually invokes ffmpeg with subprocess.run(), I don't think that LD_LIBRARY_PATH makeWrapper really does enough (or anything) to fix that. I think you just need to patch that, utilizing subtituteAll.

Good point and nice catch, in my case ffmpeg was in PATH when I tested so I didn't run into that. Replacing `LD_LIBRARY_PATH` with `PATH` in the wrapper should be enough. Substitution or patching makes updates unnecessarily hard if the invokation moves to a different file.
