From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whisper-cpp: segfault on initializing (any?) backend due to no backends being present
Date: Thu, 22 May 2025 10:25:11 +0000
Message-ID: <409684.c2900698212@nixpkgs.nixlore.dev>
In-Reply-To: <409684@nixpkgs.nixlore.dev>
References: <409684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409684#issuecomment-2900698212
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And that's our real culprit: https://github.com/ggml-org/whisper.cpp/commit/21d890d53441a08e36992b0f68221f38b715789d

Reverting this commit on top of v1.7.5 seems to produce a working binary. Perhaps this is an upstream issue, after all.
