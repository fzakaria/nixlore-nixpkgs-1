From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*: Don't remove shell scripts, they are invoked by JetBrains Gateway
Date: Sat, 31 May 2025 12:05:15 +0000
Message-ID: <409655.c2925092228@nixpkgs.nixlore.dev>
In-Reply-To: <409655@nixpkgs.nixlore.dev>
References: <409655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409655#issuecomment-2925092228
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That change was authored by @hacker1024: [5ed7d4c](https://github.com/NixOS/nixpkgs/commit/5ed7d4c9a3fefad046e3e6fda2b2c8098d1e9639)
> 
> I'm not sure of the motivation as it was part of a larger change.

JetBrains deprecated the launch scripts, and you get a warning in the IDE if you use them. https://github.com/NixOS/nixpkgs/pull/334777/commits/5780c70ee27b511f49140dbcb3b2739de4ca27ef switched to linking the executable to `$out/bin` directly in place of the script, but it was not being wrapped properly - hence https://github.com/NixOS/nixpkgs/pull/334777/commits/5ed7d4c9a3fefad046e3e6fda2b2c8098d1e9639.

IIRC, I just chose to delete the launcher scripts rather than wrap both entrypoints. We only install one of the two entrypoints in `$out/bin` anyway, and this should be the path used to launch the IDEs regardless of what is actually backing it.
