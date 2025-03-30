From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.testers.runNixOSTest failure (OSError: AF_UNIX path too long) when test name is "long" on macOS
Date: Sun, 30 Mar 2025 14:45:12 +0000
Message-ID: <345911.c2764594999@nixpkgs.nixlore.dev>
In-Reply-To: <345911@nixpkgs.nixlore.dev>
References: <345911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345911#issuecomment-2764594999
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must be misunderstanding something:
 * nix-darwin does not use sandbox (IIUC), so TMPDIR set before I run my command should work
 * inside the linux builder, `OSError: AF_UNIX path too long` shouldn't happen, as this is a macOS limitation.
 
Here's the full test case for completeness sake: https://github.com/ParetoSecurity/agent/blob/d6eede57f8608f3b9256442ed3dfe2d51afe8c17/test/integration/luks.nix
