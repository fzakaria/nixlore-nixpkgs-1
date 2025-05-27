From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add PAM support to SLURM
Date: Tue, 27 May 2025 22:02:29 +0000
Message-ID: <384285.r2872843237@nixpkgs.nixlore.dev>
In-Reply-To: <384285@nixpkgs.nixlore.dev>
References: <384285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384285#pullrequestreview-2872843237
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `pam_slurm`/`pam_slurm_adopt` are primarily meant to gate SSH logins. For PAM rules that are only applicable to some PAM services, we should allow configuring the rules for each service independently.

To do that, you can move the new options to `pamOpts`. That will put the options under (for example) `security.pam.services.<name>.slurm`, where `<name>` is a PAM service like `login`, `sshd`, `sudo`, `passwd`, etc.

If there is a use case for it, the config defaults for PAM services can be set based on a `security.pam`-level option. For example, `security.pam.services.<name>.p11Auth` defaults to `security.pam.p11.enable`.
