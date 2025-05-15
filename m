From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 09:12:11 +0000
Message-ID: <406825.c2883122256@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2883122256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long-term this check might be a candidate for merge-queues (using github's native merge queues) i.e. only running this check in the merge-queue and not in the pull request. @wolfgangwalther I don't know what your long-term plans are, but I think merge-queues would solve some issues. i.e. we would always have the store paths computed ahead of merging to master and than not run any CI on the master branch and we can have potentially expensive checks run in the merge queue as we can make use of batching multiple pull requests in one go. Also we would no longer have the issue if the CI results are old when we merge things and the merge button can pressed without having for the CI to complete.
