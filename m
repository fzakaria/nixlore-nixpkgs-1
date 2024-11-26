From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Tue, 26 Nov 2024 10:33:56 +0000
Message-ID: <359152.c2500251072@nixpkgs.nixlore.dev>
In-Reply-To: <359152@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#issuecomment-2500251072
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a motivating example (say, Slack or Zoom or something) for these derivation factories?
> 
> Yes. The `unpackPhase` for all `.deb`-sourced and `.rpm`-sourced packages (mostly printer drivers it appears) is basically identical; this avoids some code duplication. If you want, I can touch a few packages to demonstrate.

Note: that the unpackPhase for all of thees deb files was already unnecessary, when dpkg was added to the nativeBuildInputs, as it contains a hook that does that for you.
