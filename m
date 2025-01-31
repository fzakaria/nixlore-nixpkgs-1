From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] incus: 6.8.0 -> 6.9.0
Date: Fri, 31 Jan 2025 21:23:17 +0000
Message-ID: <376767.c2628422283@nixpkgs.nixlore.dev>
In-Reply-To: <376767@nixpkgs.nixlore.dev>
References: <376767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376767#issuecomment-2628422283
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something to do with https://github.com/lxc/incus/pull/1547 subtly breaks read/write 9p mounts? As in, I get permission denied errors in the guest. Switching to virtiofs seems to sort it. This is probably only going to mess up people like me doing weird manual mounts - I assume the agent will handle it for most people.
