From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Remove all uses of `lib.mdDoc`
Date: Mon, 22 Apr 2024 08:38:10 +0000
Message-ID: <300735.c2068819451@nixpkgs.nixlore.dev>
In-Reply-To: <300735@nixpkgs.nixlore.dev>
References: <300735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300735#issuecomment-2068819451
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Over at [ngi-nix/ngipkgs](https://github.com/ngi-nix/ngipkgs) we're running a CI job that evaluates with `NIX_ABORT_ON_WARN=true`. (We do this to catch option deprecations. I have seen many times more warnings for the *user* than for the developer, like `lib.mdDoc` deprecation.) Currently, `lib.mdDoc` still seems to exist but print a warning (see https://github.com/NixOS/nixpkgs/pull/304277) which consequently makes our builds fail (https://github.com/ngi-nix/ngipkgs/actions/runs/8780863139/job/24091654727).

Is there any chance the timeline for removing `lib.mdDoc` can be (significantly) accelerated? IMO removing it in Nixpkgs and telling downstream to fix it (they may also `lib = lib // { mdDoc = x: x; }` locally as a very quick workaround) is better than dragging on warnings for months.

Don't worry, if you respond with "no, we're clear on leaving it in until 24.11" then I'll not discuss any further and change the CI job, but it's not entirely clear to me that this is so fixed at this point...
