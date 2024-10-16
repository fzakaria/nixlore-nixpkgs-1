From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: init at 1.5.8
Date: Wed, 16 Oct 2024 05:57:46 +0000
Message-ID: <346844.c2415799803@nixpkgs.nixlore.dev>
In-Reply-To: <346844@nixpkgs.nixlore.dev>
References: <346844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346844#issuecomment-2415799803
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattpolzin I did consider if that would be a problem, but seemed like a minor one since:
- PR by me so it's unlikely that someone else would add commits to it
- contents of the PR are fully tool generated and don't contain any human input (`go get` + `go mod tidy`)
- if the PR changes the hash change prevents it from doing anything malicious other than breaking future builds

But that said, the concern is still valid and there's a way around it. Instead of referring to the PR diff we can refer to the commit diff. That way it's both idiomatic from nixpkgs perspective as it avoids adding unnecessary patches to the repo, as well as stable as it wont change even if new commits happen in the PR.

So this is what I changed in the latest version :)
