From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: vendor esbuild
Date: Sun, 22 Oct 2023 02:11:42 +0000
Message-ID: <261568.c1773972375@nixpkgs.nixlore.dev>
In-Reply-To: <261568@nixpkgs.nixlore.dev>
References: <261568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261568#issuecomment-1773972375
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah i haven't built it on there yet so i hadn't come across it

i think a better solution might be continuing to follow the lockfile, as the arch's we're targeting here are already specified in upstream's `pnpm-lock.yaml` and can be downloaded on aarch64 systems. the only reason this doesn't happen now is due to the deps already being cached by their outputHash, which will only be for x86_64 at the moment. to get around this, you can build the pnpm-deps attribute with no substitutors on aarch64 and add the resulting hash to the expression. i have a full example of this [here](https://github.com/getchoo/nixpkgs/commit/1e7ccdabd1633c72c1ce91dc472bc90f717167d0) - the only other change needed is a glob for the unpacked directory since it appears to use the name of the architecture on non-x86_64 platforms. 

maybe we could cherry pick that here and add hashes for the other architectures as needed? :p
