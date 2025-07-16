From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Wed, 16 Jul 2025 17:03:45 +0000
Message-ID: <419026.c3079485429@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3079485429
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm PyCharm builds and starts with JDK changes from this PR. However, whenever I open a markdown file, a JCEF segfault occurs.
This does not happen with
```
separateDebugInfo = false;
__structuredAttrs = false;
```
override. However, it might be one of my patches that caused the issue.
@aoli-al Can you check that markdown works for you?

Side notes:
- Aqua and Writerside are both dead ides and can be removed
- fsnotifier should probably be used directly from nixpkgs (not via some roundabout way, as it has an essential patch for hardlinks)
