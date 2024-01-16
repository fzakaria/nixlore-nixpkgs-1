From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: Fix build
Date: Tue, 16 Jan 2024 17:31:34 +0000
Message-ID: <281011.c1894198256@nixpkgs.nixlore.dev>
In-Reply-To: <281011@nixpkgs.nixlore.dev>
References: <281011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281011#issuecomment-1894198256
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPackages.pytorch-pfn-extras` can be patched to remove the version check. Doing so results in a successful build, but yet again failing checks, as it seems to require `pythonPackages.onnxruntime` for some of its tests now.

So that one also won't work until onnxruntime 1.17.0 releases or someone backports relevant changes
