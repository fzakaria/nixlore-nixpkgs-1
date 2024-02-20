From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workDir doesn't work
Date: Tue, 20 Feb 2024 02:29:51 +0000
Message-ID: <289422.c1953388261@nixpkgs.nixlore.dev>
In-Reply-To: <289422@nixpkgs.nixlore.dev>
References: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422#issuecomment-1953388261
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module is really not easy for me to follow. I wish this were parameterized systemd units and used systemd state dirs more normally. I really don't think I can fix this without resurrecting my re-write.

I really hope someone can look. The way workDir is setup, linked to stateDir, tied to the bind mounts, and the ordering of stuff makes this non-trivial. But also, as far as I can tell `workDir` is basically completely broken and unusable.

Given that, and the default behavior to put the state in temporary storage, means that using the github-runner for nixpkgs-related things is indeed quite painful. Every single time the service or computer restarts, I have to very slowly reclone nixpkgs.
