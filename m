From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server_8_0: fix mysqld_safe.sh FIND_PROC resolution
Date: Thu, 03 Jul 2025 08:07:41 +0000
Message-ID: <421764.r2982116771@nixpkgs.nixlore.dev>
In-Reply-To: <421764@nixpkgs.nixlore.dev>
References: <421764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421764#pullrequestreview-2982116771
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So, it's a little wild to me that their build-system (MySQL is also affected btw) allows to create broken shell scripts. IMHO this is something that should be reported to upstream.

Considering the hackiness of this approach, I do wonder if it'd be easier to just patch away the check in https://github.com/percona/percona-server/blob/cc63c044c6d7b07859acd3ff1bc41eccb95d01b1/scripts/CMakeLists.txt#L243-L244 and leave a comment on why this is the correct approach.\

What do the other maintainers think?
