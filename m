From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.primp: 0.6.5 -> 0.12.0
Date: Sun, 09 Feb 2025 16:54:10 +0000
Message-ID: <379881.c2646402914@nixpkgs.nixlore.dev>
In-Reply-To: <379881@nixpkgs.nixlore.dev>
References: <379881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379881#issuecomment-2646402914
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that I wasn’t updating `vendorHash` after changing `boringssl`’s `src`, which caused the build to fail.

A tip for anyone trying to fix this:

Set `modRoot = “./src”;` when overriding `boringssl`’s attrs to update `vendorHash`, since the revision of `boringssl` we are using is from `master-with-bazel` branch, where `go.mod` exists in the `src` subfolder.
