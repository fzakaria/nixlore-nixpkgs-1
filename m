From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Sat, 04 Oct 2025 14:19:30 +0000
Message-ID: <407091.c3368292472@nixpkgs.nixlore.dev>
In-Reply-To: <407091@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#issuecomment-3368292472
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally I had mentioned doing `if [ -t 1 ]; then $CMD >/dev/tty; fi` which would print directly to the TTY. Some folks don’t seed to like this idea since it can’t be redirected, but what it can do is print status messages to the terminal without touching stdin/stdout/stderr which have different purposes. I would be concerned about non-error messages causing other scripts to using `nix-prefetch-scripts` (such as `npins` as well as an unreleased project I am working on) to have status info noise in either stdout or stderr that isn’t related to the actual programs. Having it on `/dev/tty` means even those scripts can benefit from your status messages without preventing piping ergonomics—I would expect piping to `nix-fetch-fossil … | jq …` to ‘just work’ which is why I was curious if you had tested it with `pipefail` from Bash, etc.

Not claiming to be an authority, just wanting to get your thoughts/feedback on the matter.
