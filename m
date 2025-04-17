From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement Conditional imports
Date: Thu, 17 Apr 2025 23:00:56 +0000
Message-ID: <399527.c2814171501@nixpkgs.nixlore.dev>
In-Reply-To: <399527@nixpkgs.nixlore.dev>
References: <399527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399527#issuecomment-2814171501
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have yet to look into this solution in more detail, but my first concerns are
- The file is still loaded, leading to a false sense of laziness. Loading the file is only avoidable with fixpoint _iteration_ but that seems unacceptable.
- `options` can have `config`-like effects due to option declaration merging. The conditional module is not entirely disabled.
- What about `disabledModules`?
- More complexity / leaky abstraction
