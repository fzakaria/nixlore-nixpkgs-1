From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd-oomd: add After=systemd-sysusers.service
Date: Thu, 10 Jul 2025 12:45:39 +0000
Message-ID: <424035.c3057307183@nixpkgs.nixlore.dev>
In-Reply-To: <424035@nixpkgs.nixlore.dev>
References: <424035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424035#issuecomment-3057307183
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh, I'm a bit hesitant on this one. DynamicUser=yes implies some sandboxing. We need to make sure it doesn't render oomd ineffective.

We should also check back with upstream on why this is not DynamicUser for them, there probably is a reason - at least they've been moving some of the services to DynamicUser where it was possible.
