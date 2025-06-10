From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Tue, 10 Jun 2025 22:24:58 +0000
Message-ID: <415695.c2960717527@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2960717527
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could probably use an LLM for that... (I'll show myself out!)

I think the important part is checking if there's a change at all. That should be automated, and imho more often than just every 24 hours. I mean, if a publisher distributes directly there's basically no additional waiting time between the update announcement and the user getting the new version installed in background. If we compare this to nixpkgs... update published -> branch/PR created -> tests running -> approval -> channel propagation and backports -> lazy users running their updates less than once a week... Okay, we can't influence the last point there, but we should reduce the times required for the other steps as much as possible. Automation is the logical consequence. 

I'm no nix-expert, or an experienced nixpkgs-maintainer or so. I can't tell how easy or complicated it would be to unify the various browser packages enough to get automation in place. But I'd probably separate chromium-based browsers from firefox-variants and treat them separately in the first place. Maybe additionally split them into open-source (or compiled from source) vs repackaged binaries. The other option would be what @Daholli suggested: Version bump automation, but not limited to browsers only. Maybe combined with an opt-in flag and smoke-tests in the package. A bot could detect such a bump, run the build and tests and auto-merge if no issues observed. I'd probably add some semver parsing and limit automated merges to minor/patchlevel changes. 

Basically similar to renovate with proper rules. 

// I'm also fine merging a PR with a version bump on any browser if I'm the first reacting!
