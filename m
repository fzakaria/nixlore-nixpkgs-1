From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix channel blockers for Rust 1.80
Date: Tue, 06 Aug 2024 09:24:05 +0000
Message-ID: <332176.c2270810662@nixpkgs.nixlore.dev>
In-Reply-To: <332176@nixpkgs.nixlore.dev>
References: <332176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332176#issuecomment-2270810662
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I get it. The 1.4.1 release dates from May 2023 and do not contain the latest network fixes we pushed late 2023. 1.4.1 can be considered as broken for NixOS. We did a rollback here (not your fault just to be clear).

However, 1.4.1 do not depend on time yet (through the term crate). The current main depends on time `0.3.20`, so do not have the fix introduced in time `0.3.35`.

I'll fix that tonight and ask upstream to cut a new release.
