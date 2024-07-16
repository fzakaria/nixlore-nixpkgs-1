From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Tue, 16 Jul 2024 11:59:27 +0000
Message-ID: <327063.c2230712031@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2230712031
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I've seen projects that don't even provide their own `Cargo.lock` in-repo (like https://github.com/sched-ext/scx).

For these, as long as there are no git dependencies, there's still no need to read Cargo.lock from Nix with all the eval penalty that imposes. We can just copy the file into the source tree, which should be very low overhead.  And that would mean we can treat empty outputHashes as a robust indicator.  (Though there should be an option for out-of-tree projects to allow it.)
