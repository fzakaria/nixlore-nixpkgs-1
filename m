From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.10 -> 0.1.16, fix build
Date: Sat, 17 Aug 2024 20:33:35 +0000
Message-ID: <331327.c2294978265@nixpkgs.nixlore.dev>
In-Reply-To: <331327@nixpkgs.nixlore.dev>
References: <331327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331327#issuecomment-2294978265
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I double checked, I had `sandbox = true` enabled, that's the reason the tests were failing. I built again 53c2409de55d91b0f2ba1407cd1053ce98ffc154 (before the force-push and adding `SystemConfiguration` to build inputs), with sandbox disabled, and it works.

I think there is no need to disable the tests, because the Hydra builders do not use the sandbox? They pass here: https://cache.nixos.org/log/1x47wkyimz0kpbpd0kwrrw00cr3ddanx-fh-0.1.10.drv.
