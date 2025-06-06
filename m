From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: restrict X-mount.subdir to real mounts
Date: Fri, 06 Jun 2025 07:21:32 +0000
Message-ID: <414405.c2948339175@nixpkgs.nixlore.dev>
In-Reply-To: <414405@nixpkgs.nixlore.dev>
References: <414405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414405#issuecomment-2948339175
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I've seen too is that if we need patches for specific usecases (like the kubernetes one) we can sometimes "feng shui" them to avoid a mass rebuild and reduce change latency (such as Kubernetes being broken for a release). However, this also creates a form of tech debt, so I do tracking issues (like #409339) to track that and fix it, so we do not create an API and accidentally have consumers of it down the road.

It has basically been mostly about a balance of reducing latency to have a fix and not accidentally creating permanent tech debt, from what I have seen so far.

For this one, we'd basically have to amend withPatches to last for another staging cycle and make it work, or just clarify that people have to use a patch if they'd like to do this thing with stage1. So I'm more inclined to let this one ride for another staging cycle rather than needing to fix k[38]s for a release where people will be using it.
