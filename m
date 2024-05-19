From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Sun, 19 May 2024 17:06:16 +0000
Message-ID: <296049.c2119302311@nixpkgs.nixlore.dev>
In-Reply-To: <296049@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#issuecomment-2119302311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw other projects using `node2nix` and it seemed like a very solid approach, instead of relying on the package versions in the nixpkgs.

But that's exactly what we want to do. We want to link against the system libraries provided by us and not some vendored things.

Also both composer2nix and node2nix rely on code generation which is not the preferred method anymore as it makes upgrades harder and more complicated and requiring bigger custom update scripts.

> Do you consider that I should re-write the PR to use buildComposerProject instead? 

Yeah, that would probably be the best solution.

> I would rather not, but I understand the issue of `diffs` that could become a risk due to difficulty to review.

That shouldn't be a problem.
