From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attempt to fix redpanda-server (WIP)
Date: Mon, 18 Mar 2024 10:02:46 +0000
Message-ID: <272521.c2003416759@nixpkgs.nixlore.dev>
In-Reply-To: <272521@nixpkgs.nixlore.dev>
References: <272521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272521#issuecomment-2003416759
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything is in [fornybar/redpanda.nix](https://github.com/fornybar/redpanda.nix). AutoPatchelf-ing the binary release seems the more robust way forward. Building from sources is a bit tricky. You either need a lot of patches to build with libstdc++ or a lot of overrides to get the dependencies to build with libc++. A complete libc++ package set is not an option. It breaks the build way before you get to redpanda.

As for progress here, I cannot replay in stead of @Radvendii, but our funding for working on redpanda has ended, so getting this difficult PR finished (knowing that the next release will break it) is not a big priority.
