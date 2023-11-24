From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Remaining OpenSSL 1.1 dependents
Date: Fri, 24 Nov 2023 21:01:12 +0000
Message-ID: <269713.c1826082142@nixpkgs.nixlore.dev>
In-Reply-To: <269713@nixpkgs.nixlore.dev>
References: <269713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269713#issuecomment-1826082142
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `home-assistant-chip-core` we are at the mercy of the upstream Matter SDK. Their build system is pinned to Ubuntu 20.04, which only carries OpenSSL 1.1, so the wheels get built against that.

Building that from source is not feasible, as the Git repo with all required submodules is 27 GiB in size, before it bootstraps and downloads even more things.

Issue reported earlier this year at https://github.com/project-chip/connectedhomeip/issues/25688
