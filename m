From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: Fix Darwin builds.
Date: Tue, 15 Apr 2025 21:08:32 +0000
Message-ID: <398755.c2807520982@nixpkgs.nixlore.dev>
In-Reply-To: <398755@nixpkgs.nixlore.dev>
References: <398755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398755#issuecomment-2807520982
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to follow up, enabling static linking works with the standard `env.CGO_ENABLED = 0`

On x86_64-linux, dynamically linked is:
NAR Size: 406.91 MiB | Closure Size: 440.94 MiB | Added Size: 440.94 MiB

statically linked is:
NAR Size: 405.88 MiB | Closure Size: 408.59 MiB | Added Size: 408.59 MiB 

So in this case it's even cheaper to statically link. A lot? Not really, but enough that defaulting to statically linked seems the better choice.
