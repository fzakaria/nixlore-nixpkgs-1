From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Thu, 19 Jun 2025 09:44:36 +0000
Message-ID: <363209.c2987448905@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#issuecomment-2987448905
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and indeed the bug I thought I'd introduced where mutable lingering users would have their lingering configuration removed appears, based on a quick code read, to have been already present: previously lingering users who didn't appear in the NixOS configuration would stop lingering whenever `linger-users.service` was run. The only difference is that previously the service wouldn't run if there were no users in the NixOS configuration who ought to linger.
