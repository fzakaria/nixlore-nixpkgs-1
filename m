From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Tue, 25 Feb 2025 15:13:53 +0000
Message-ID: <384838.c2682332226@nixpkgs.nixlore.dev>
In-Reply-To: <384838@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#issuecomment-2682332226
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, by how much do you think this affects build times? Since the deno build is already very long due to the time spent linking.

Build times on my MacBook M3 Pro:
- without tests: 11m
- with tests: 16m

We could also add `requiredSystemFeatures = [ "big-parallel" ];` to this derivation, I think it's justified.
