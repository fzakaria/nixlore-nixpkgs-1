From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Flutter Android builds with Gradle 8.9+
Date: Tue, 10 Jun 2025 17:29:00 +0000
Message-ID: <412907.c2960079219@nixpkgs.nixlore.dev>
In-Reply-To: <412907@nixpkgs.nixlore.dev>
References: <412907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412907#issuecomment-2960079219
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more thinking, I have a question.

It's my understanding that this fix is reliant on flutter passing the correct flag to gradle during build. Because of that, this fix still doesn't address the fact that every gradle task is still broken if invoked outside of the flutter CLI (e.g. using the Gradle wrapper), as well as the fact that Flutter Android projects can't be imported by IntelliJ, as Gradle crashes when reloading. So, I guess my question is if there could be another workaround that also fixes the main issue, as well as those side issues I mentioned and, if not, if you know what would be needed to mitigate this. And would it require upstreaming changes to Gradle, for instance?

To be clear, I'm not asking that to get it implemented in this PR, but rather to understand the effort required / implementation path to fix those issues in the future! Thanks!

EDIT: rewritten to emphasize the fact that those issues are already present in the current flutter version (without this PR merged)
