From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sun, 24 Nov 2024 09:52:59 +0000
Message-ID: <354535.c2495908822@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2495908822
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`appimage.tests.image-hello-cowsay` breaks after this commit, as `$out` is no longer occupied by `runInLinuxVM` during `preVM`, and the `rm "$out"` line fails.

It's a good change since $out is no longer arbitrarily occupied. Still, it needs a release note entry because of its backward incompatibility.

I should have tested `apptainer.tests.image-hello-cowsay` before approving this PR. That's my fault.
