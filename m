From: "alejandro-angulo" <alejandro-angulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_{2_3,unstable}: 2.3.0 -> 2.3.1
Date: Fri, 18 Apr 2025 05:51:21 +0000
Message-ID: <388821.c2814604778@nixpkgs.nixlore.dev>
In-Reply-To: <388821@nixpkgs.nixlore.dev>
References: <388821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388821#issuecomment-2814604778
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebooting does indeed resolve the issue. I ran into another complication though, I was updating a machine using [deploy-rs](https://github.com/serokell/deploy-rs), and its auto-rollback feature was preventing me from updating properly.

I had to specify `--auto-rollback false` to deploy (the deployment will fail but you will still end up with an updated linux kernel). After that deployment failed I was able to reboot my machine and re-run `deploy` (this time without `--auto-rollback false`).

Sorry for necroposting but I stumbled on this after some googling and I hope it helps someone else.
