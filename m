From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Wed, 02 Oct 2024 15:42:02 +0000
Message-ID: <338264.c2389005725@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2389005725
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On macOS I found that hash is not stable because `vendor_dir/bazel-external/` contains links to build directory which is not stable too, for example:

This should be fixed. We shouldn't have been retaining the `bazel-external` dir anyway.

There was some odd issue with permissions in the darwin deps build, so I'm hoping using `mktemp -d` fixes it.
