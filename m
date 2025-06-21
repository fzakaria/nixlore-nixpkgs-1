From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: add jlab CLI tool, add flag to install example patterns
Date: Sat, 21 Jun 2025 13:56:33 +0000
Message-ID: <418704.c2993596383@nixpkgs.nixlore.dev>
In-Reply-To: <418704@nixpkgs.nixlore.dev>
References: <418704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418704#issuecomment-2993596383
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, the original difference between `jlab` and `jugglinglab` is that the `jlab` launcher script sets `JL_WORKING_DIR` to some value, and also that the launcher script itself supplies a default `help` argument. Another difference is that `jugglinglab` only accepts `start` and `open` as commands.

Upstream determined whether or not we're running `jlab` or `jugglinglab` by checking whether `JL_WORKING_DIR` was set.
In your solution, you set `JL_WORKING_DIR` for both scripts, meaning that the only difference left between `jlab` and `jugglinglab` was the default command.

Also, because it thought it was in CLI mode, `jugglinglab` also accepted the commands that were supposed to be passed to `jlab`, while it originally only allowed `start` and `open`.
