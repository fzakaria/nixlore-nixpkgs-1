From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: expose `darwinVersionInputs`; python312Packages.{shiboken6,pyside6}: use `qt6.darwinVersionInputs`
Date: Fri, 15 Nov 2024 04:37:39 +0000
Message-ID: <354599.c2477945684@nixpkgs.nixlore.dev>
In-Reply-To: <354599@nixpkgs.nixlore.dev>
References: <354599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354599#issuecomment-2477945684
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm holding `staging-next` PRs wrong, but I'm pretty sure this PR broke evaluation of pyside6 on non-Darwin platforms. OfBorg skipped building it, as it now depends on `apple-sdk-15.0` on Linux. Naturally, this also broke any package that depends on `pyside6`. (including `kdePackages.falkon`, which is how I got to this issue)
