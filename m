From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Sat, 07 Sep 2024 01:18:40 +0000
Message-ID: <340073.c2334984932@nixpkgs.nixlore.dev>
In-Reply-To: <340073@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#issuecomment-2334984932
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed an issue with the current setup: `/run/netdata` gets re-created on every service restart, but the tmpfiles creation is not re-triggered. I'll try to move to `/var/lib/netdata/ndsudo` instead, to preserve links between service restarts.
