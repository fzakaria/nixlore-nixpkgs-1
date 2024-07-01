From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: fix command paths
Date: Mon, 01 Jul 2024 23:32:41 +0000
Message-ID: <323685.r2152400975@nixpkgs.nixlore.dev>
In-Reply-To: <323685@nixpkgs.nixlore.dev>
References: <323685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323685#pullrequestreview-2152400975
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with this change. These are just defaults and work fine if the user has them installed and in PATH. They are optional dependencies and the user may choose completely different tools to use instead. foot is even functional if no tool set here is available.

By patching them in, we make those two extra store paths a hard dependency of foot that always needs to be downloaded which isn't necessarily the user's intent. If the user wants to achieve the same (absolute paths to these tools) it is still possible via `foot.ini`.
