From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Mon, 22 Apr 2024 10:26:57 +0000
Message-ID: <290979.c2069037888@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-2069037888
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated PR removes the previously introduced "generic" options (`virtualisation.containers.cdi.{static,dynamic}`) and introduces a more specific `hardware.nvidia-container-toolkit`. This is more modest than the previous interface, will be easier to maintain, and should be compatible with implementing a new generic interface later after the release. I think we should merge this. We should also post a warning in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/.

I updated https://github.com/NixOS/nixpkgs/issues/290609 to reflect this new direction, and I updated the message in the "feature freeze" issue to refer other issues with the current CDI implementation. Notably, we still need to follow up with a fix to the incomplete deployment issue (dependencies of the host drivers and tools not being mounted).

Before this PR is merged I'd like the commit history to be updated. Ideally, the PR be split into two commits: one for deprecation of the previous interface (the file moves, attribute renamings, &c), and one for the new feature (the FHS bin/libs paths)

@ereslibre thanks again for driving this
