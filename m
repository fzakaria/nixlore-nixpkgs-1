From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Thu, 11 Dec 2025 04:06:49 +0000
Message-ID: <379637.c3639991197@nixpkgs.nixlore.dev>
In-Reply-To: <379637@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#issuecomment-3639991197
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It feels like there may be a way to use the `finalAttrs` fixpoint to keep `checkPhase` and `installCheckPhase` in sync...

`buildPythonPackage` has been passing `checkPhase` to `installCheckPhase` once received and drop `checkPhase` immediately long before this PR, and I'm a bit reluctant to change it.

How about teaching `overridePythonAttrs` to keep `checkPhase` and `installCheckPhase` in sync? I made this change at PR #469804 , which should cause few or no rebuilds after this PR is merged.
