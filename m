From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc{10,11,12,13,14}: reorder .cfi_startproc with label
Date: Sat, 09 Nov 2024 10:25:01 +0000
Message-ID: <354734.c2466162128@nixpkgs.nixlore.dev>
In-Reply-To: <354734@nixpkgs.nixlore.dev>
References: <354734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354734#issuecomment-2466162128
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are underneath `stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && buildPlatform == hostPlatform && hostPlatform == targetPlatform`, which seems wrong? They should probably be higher up in the file and non‐conditional.

they can't. they must be applied after the patch fetched just above because the above patch adds a cfi_startproc just below the cfi_startproc in the virgin file which also needs to be re-ordered.
