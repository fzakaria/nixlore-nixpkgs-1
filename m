From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: init at 0.1.5
Date: Sun, 26 May 2024 05:12:57 +0000
Message-ID: <314680.c2132069460@nixpkgs.nixlore.dev>
In-Reply-To: <314680@nixpkgs.nixlore.dev>
References: <314680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314680#issuecomment-2132069460
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a little tool  I wrote that helps exploring bazel projects and also provides some dependency cleaning features.

However it seems to not work well to build as package on nix. I suspect this is because I am using bzlmod ?

Observed
  * Even after the fixed derivation of all dependencies has been determined, bazel still seems to want to talk to the bazel repository and errors such as `Error accessing registry https://bcr.bazel.build/: Unknown host: bcr.bazel.build` show up after switching to sandboxing.
  * In general, the fixed derivation hash seems to be different on different platforms. Not only between platforms (CI shows difference between aarch64 and x86_64 Linux), but as well on the same platform: the CI has a different hash for x86_64 than even my own x86_64 machine at home.
  * I even removed one of the not really needed dependencies in a patch, as you see in the commit, but also no difference (_edit:_ now removed that again as it was not influencing the issue)

Are bzlmod projects not well-supported currently ?
Sending to @aherrmann for review as you have a good knowledge of both Nix and Bazel.
