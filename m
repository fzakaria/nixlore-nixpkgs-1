From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Tue, 19 Nov 2024 20:36:26 +0000
Message-ID: <357162.c2486699618@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2486699618
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can break packages that have a call to `ant` inside of their build process.

~~Should I run `nixpkgs-review` on the changes and add `dontUseAntBuild`/`dontUseAntCheck` to builds that fail because of this change?~~ Done, see below.

>  Hooks should not be directly included with the package they're wrapping.

Is there any consensus about whether we should include setup hooks in the packages themselves?

I'm conflicted: I agree that this can cause headaches when introducing a new hook into an existing package, but many packages do include a setup hook by default (like `cmake`).
