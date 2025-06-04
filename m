From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: 5.12.3 -> 5.14.3
Date: Wed, 04 Jun 2025 13:48:33 +0000
Message-ID: <409854.c2940115445@nixpkgs.nixlore.dev>
In-Reply-To: <409854@nixpkgs.nixlore.dev>
References: <409854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409854#issuecomment-2940115445
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kinda weird how they depend on each other: when you update `telegram-desktop`, you need to move the forks along or they will probably not build (this time because of the upstreamed patch). But if you update a fork, you need to update the normal telegram as well... Just a thought: Does it make sense to just set `inherit (previousAttrs) version;` and add a comment so that it's clear from the file that these need to be updated in sync?
