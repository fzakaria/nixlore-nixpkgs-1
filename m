From: "schradert" <schradert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gauntlet: init at 12
Date: Mon, 06 Jan 2025 21:40:43 +0000
Message-ID: <371558.c2573975856@nixpkgs.nixlore.dev>
In-Reply-To: <371558@nixpkgs.nixlore.dev>
References: <371558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371558#issuecomment-2573975856
X-GitHub-Login: schradert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also authored the working derivation [upstream](https://github.com/project-gauntlet/gauntlet) that this solution is based upon, which relies on tooling that can't be used in nixpkgs (i.e. [crane](https://github.com/ipetkov/crane)). That helped me avoid an issue in this current PR: cargo vendoring in `buildRustPackage` fails with different sources of the same package. In developing the upstream implementation before switching to crane for other reasons, the solution in #282798 did work. However, as you can see in the code comments, the workarounds I attempted while awaiting these fixes were not successful.
