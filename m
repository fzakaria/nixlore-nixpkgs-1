From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: doesn't work for cross compiling
Date: Tue, 01 Apr 2025 20:53:44 +0000
Message-ID: <394625.c2770660902@nixpkgs.nixlore.dev>
In-Reply-To: <394625@nixpkgs.nixlore.dev>
References: <394625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394625#issuecomment-2770660902
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for this is that `${nodejs}` (and `${pnpm_9}`) always refer to the cross-compiled package. By putting them in nativeBuildInputs, they essentially get overriden to be the native package instead (it is actually a bit more complicated but that's the idea), and are added to $PATH.
