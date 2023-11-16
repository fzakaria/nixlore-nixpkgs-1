From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.16.1 -> 4.18.0
Date: Thu, 16 Nov 2023 01:04:16 +0000
Message-ID: <264431.c1813547994@nixpkgs.nixlore.dev>
In-Reply-To: <264431@nixpkgs.nixlore.dev>
References: <264431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264431#issuecomment-1813547994
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delayed response, I have been out for a few weeks and am just now catching up.

Is that log from `yarn release`?  It seems to be running the post-install script which I think is only supposed to happen from a `yarn install`.  Unless...`yarn release` does run `npm shrinkwrap`, maybe that triggers the post-install script?

The post-install script runs `yarn install` so maybe we need to pass through the `--offline` flag to those invocations.  VS Code itself also runs a bunch of `yarn install` commands so those might need to be patched as well?  I see you write to the `.yarnrc` though, maybe we just have to do the same in `lib/vscode`?

Or, if it is from the `npm shrinkwrap`, that whole shrinkwrap generation can probably be skipped.  We only need it for publishing the NPM package.
