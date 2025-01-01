From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firebase-tools
Date: Wed, 01 Jan 2025 20:16:51 +0000
Message-ID: <369813.c2567133323@nixpkgs.nixlore.dev>
In-Reply-To: <369813@nixpkgs.nixlore.dev>
References: <369813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369813#issuecomment-2567133323
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triage notes:
1. The build errors are coming from ancient versions of node-re2 and node-gyp, imported by a four year old `ajv`, see https://github.com/firebase/firebase-tools/blob/774d3f0580c8fa91c8e95378f79f28e60e1b867d/npm-shrinkwrap.json#L16C1-L17C1
2. But `@angular-devkit/core` imports ajv@8.1.1

We should be able to patch the ajv dependency to be 8.1.1 without harm. Ideally this should happen upstream.

P.S. See also https://github.com/firebase/firebase-tools/blob/774d3f0580c8fa91c8e95378f79f28e60e1b867d/firebase-vscode/webpack.common.js#L159-L165
