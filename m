From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Wed, 19 Mar 2025 15:01:55 +0000
Message-ID: <353059.c2736973067@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2736973067
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @leoperegrino,

Unfortunately, this is a different fix that I didn't have the time to open upstream. https://github.com/moby/moby/pull/49027 was about rootless Docker reading the CDI specs at all, this bug (and the one I have a reproducer for, and the one I want to open the PR for) is a timing problem: during the initialization process of the docker daemon, the CDI specs are not read early enough resulting in the CDI devices not being available.

All I can provide right now is the WIP patch I had some time ago: https://github.com/moby/moby/compare/master...ereslibre:moby:cdi-error-wip.

It's a matter of when the docker daemon reads the CDI specs.

I will try to open the PR as soon as possible, just that I wanted to have a minimal reproducer that showcases the problem, and that shows the patch I have prepared fixes it, also wanted to double check if the fix is the appropriate one.
