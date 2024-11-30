From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Sat, 30 Nov 2024 00:32:57 +0000
Message-ID: <359704.c2508756035@nixpkgs.nixlore.dev>
In-Reply-To: <359704@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#issuecomment-2508756035
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it turns out that figuring out maintainers for changed attributes is very cheap, it only depends on the eval to finish

What I'm saying is that we don't even need to depend on eval to finish. We can simply look at the files changed and use only that fact to determine who should be pinged; like code-owners.

If someone touches the files of a package I maintain, I'd want to be pinged regardless of whether it changes eval anyways.

On a second thought though, while it'd be nice, we wouldn't actually need package-eval-independent `meta` for this as we can simply assume that `<package>.meta.maintainers` exists and we know the attribute name via the by-name path of the changed files.
