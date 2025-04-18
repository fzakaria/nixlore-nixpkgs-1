From: "jokesper" <jokesper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement Conditional imports
Date: Fri, 18 Apr 2025 13:40:32 +0000
Message-ID: <399527.c2815471927@nixpkgs.nixlore.dev>
In-Reply-To: <399527@nixpkgs.nixlore.dev>
References: <399527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399527#issuecomment-2815471927
X-GitHub-Login: jokesper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pushing into disabledModules would require interleaving evaluation and exclusion of modules.

Or does it? We could take a `disabledModules = [mkIf a b]` make `b` into a conditional module with the condition `!a`.

For full functionallity we would also require conditional options. Though I would need to do some investigation into what would be required
