From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Wed, 16 Jul 2025 19:41:18 +0000
Message-ID: <420888.c3080039971@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3080039971
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://asahilinux.org/docs/sw/m1n1-user-guide/#build-options

> m1n1 stage 1 release builds packaged with the Asahi Linux Installer have both of those options set. m1n1 stage 2 release builds packaged by distros should just have RELEASE=1 (since they do not need to chainload further) and thus do not need Rust to build.

The Asahi Linux installer does chainloading for us, and it's not our responsibility since we are stage2. So I don't think chainloading should be implemented here (perhaps in a later commit if there exists a user who needs it). 

Same goes for the tools: I don't think they have a place here unless someone needs them which I don't have any evidence of (people hacking on m1n1 are using Fedora Asahi Remix or other in-project distribution).
