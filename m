From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime
Date: Sat, 06 Apr 2024 12:53:12 +0000
Message-ID: <301949.c2041074430@nixpkgs.nixlore.dev>
In-Reply-To: <301949@nixpkgs.nixlore.dev>
References: <301949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301949#issuecomment-2041074430
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is very RAM greedy with respect to the number of cores. I just tried to build the latest master and managed to build it with `--cores 2` in about 40 minutes, RAM peaking at around 35GB. This is a rather powerful machine with 7950X3D, so expect longer times according to your hardware. I also suggest running it with `-j 1` to make sure different build jobs don't interfere.
