From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Fri, 22 Aug 2025 13:20:11 +0000
Message-ID: <383225.c3214363105@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3214363105
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for taking to long to reply (holidays...). Your fix looks good to me, however, I don't understand why there is "//" in line 100?!

It's an attribute update to conditionally set `WorkingDirectory` and `BindPaths`, but only for older state versions.

> do we break existing installations?

This should have no impact on existing installations if they have stateVersion < 25.11.
