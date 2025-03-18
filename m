From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Tue, 18 Mar 2025 06:49:32 +0000
Message-ID: <363609.c2731864623@nixpkgs.nixlore.dev>
In-Reply-To: <363609@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#issuecomment-2731864623
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ive applied the required changes and uploaded the repo to github since the freedesktop gitlab is under going maintenance.
> > https://github.com/dje4321/elanmoc2
> 
> You are suggesting to create a package of fprintd based of this. And push that to nixpkgs first and then, correct this pr with the following changes. right?

You would first need to make a PR that either allows specifying a libfprint package to use with fprintd. Something like `services.fprintd.libfprint` or `services.fprintd.libfprint.package` but I think that might end up requiring a local rebuild of fprint on the target machine.  From there you would have a 2nd PR with the actual elanmoc2 package

Or you could setup a specific elanmoc2 fprintd package to that will get specified in `services.fprintd.package`

Not sure on which would be preferred in the long run.
