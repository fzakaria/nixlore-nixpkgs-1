From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 13:05:59 +0000
Message-ID: <318306.c2158301876@nixpkgs.nixlore.dev>
In-Reply-To: <318306@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#issuecomment-2158301876
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, apparently it's `admin`, not to be confused with `adm`, which should not hand out sudo access. At least assuming stock `sudoers` files, and noone confusing it the other way round :scream: .

I still think there's very little on NixOS these days still logging to `/var/log` , which is not to the journal, so I'd prefer to not add this group to the alloy service by default.

Considering we don't configure ACLs for other files in `/var/log`, users need to do some work to make it available for the alloy service, so I'd rather keep it opt-in (and granting the alloy user access might be the cleaner choice).
