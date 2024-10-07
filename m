From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collectd: bring back xencpu plugin
Date: Mon, 07 Oct 2024 18:37:22 +0000
Message-ID: <347148.r2352674772@nixpkgs.nixlore.dev>
In-Reply-To: <347148@nixpkgs.nixlore.dev>
References: <347148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347148#pullrequestreview-2352674772
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm worried this may cause a regression w.r.t #148961. There should be a check to remove the Xen plugin if we're not building for x86_64, at least until #345217 is fixed up and merged.

Also, perhaps the module needs to be updated to run with root permissions **if** Xen is enabled on the same configuration. (I'm assuming nobody will use this in a domU)
