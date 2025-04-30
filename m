From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: 2.4.0 upgrade broken
Date: Wed, 30 Apr 2025 19:25:41 +0000
Message-ID: <402135.c2843057482@nixpkgs.nixlore.dev>
In-Reply-To: <402135@nixpkgs.nixlore.dev>
References: <402135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402135#issuecomment-2843057482
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the docs, a fix would be to remove that option and just hand over a claim token string: <https://learn.netdata.cloud/docs/netdata-cloud/connect-agent-to-cloud#automatically-via-a-provisioning-system-or-the-command-line> This seems to me to be the most robust option and would force users to update. Since the format is now different.

---

**Edit** Issue I see with just a string is that you will have the token in the nix store, which is not ideal. But the problem is that we need to make sure that users update since the format has changed.
