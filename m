From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sun, 24 Nov 2024 10:57:19 +0000
Message-ID: <354535.c2495937259@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2495937259
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still have to understand how it's used for docker.

It's used in `runWithOverlay`, which does a `preVM = vmTools.createEmptyImage`. This will create `$out` as a directory anyway. So this should continue to work as is.

I think the only broken case is indeed `apptainer.tests.image-hello-cowsay`.
