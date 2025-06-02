From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*: Don't remove shell scripts, they are invoked by JetBrains Gateway
Date: Mon, 02 Jun 2025 08:47:32 +0000
Message-ID: <409655.c2929491793@nixpkgs.nixlore.dev>
In-Reply-To: <409655@nixpkgs.nixlore.dev>
References: <409655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409655#issuecomment-2929491793
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> JetBrains deprecated the launch scripts, and you get a warning in the IDE if you use them. [5780c70](https://github.com/NixOS/nixpkgs/commit/5780c70ee27b511f49140dbcb3b2739de4ca27ef) switched to linking the executable to `$out/bin` directly in place of the script, but it was not being wrapped properly - hence [5ed7d4c](https://github.com/NixOS/nixpkgs/commit/5ed7d4c9a3fefad046e3e6fda2b2c8098d1e9639).
> 
> IIRC, I just chose to delete the launcher scripts rather than wrap both entrypoints. We only install one of the two entrypoints in `$out/bin` anyway, and this should be the path used to launch the IDEs regardless of what is actually backing it.

Thank you for the background, that makes a lot of sense. 

Doing a quick `grep -r "rider.sh" .` in the rider root directory reveals several references to "rider.sh" in the code still, especially relevant for me, `./rider/bin/remote-dev-server.sh`.


I have reworked the installPhase script to wrap both the "native" launcher and the `.sh` launcher if they exists now.
