From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lz4: use CMake to build
Date: Fri, 21 Jun 2024 14:21:33 +0000
Message-ID: <318512.c2182851656@nixpkgs.nixlore.dev>
In-Reply-To: <318512@nixpkgs.nixlore.dev>
References: <318512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318512#issuecomment-2182851656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks at least `arrow-cpp`, which now fails to find lz4.

Likely commit is ead868553bb3e9b7ef6834843050299e297dd746, that fails to evaluate, because `finalAttrs` gets only introduced in 59238b728ca666478123c95e591aff727d0ae141.
