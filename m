From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/buildDotnetModule -- cannot get package to build
Date: Mon, 16 Jun 2025 12:15:36 +0000
Message-ID: <417016.c2976429130@nixpkgs.nixlore.dev>
In-Reply-To: <417016@nixpkgs.nixlore.dev>
References: <417016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417016#issuecomment-2976429130
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs could certainly be improved.  There may also be things we could do to make this less error prone.

There's a remote possibility that there's some way to use store paths in `projectPath` to do an out-of-tree build with the right msbuild params, so I'm not sure we should make that an error.

We could change `fetch-deps` to disable the default output path if it's a store path, since that will never be writable, and show usage.
