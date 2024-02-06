From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: implement a way to override a property based on its previous value
Date: Tue, 06 Feb 2024 07:29:01 +0000
Message-ID: <286578.c1928927149@nixpkgs.nixlore.dev>
In-Reply-To: <286578@nixpkgs.nixlore.dev>
References: <286578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286578#issuecomment-1928927149
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I read through those PRs and while similar, I don't think they are quite the same and, in my humble opinion, my proposal, assuming someone would come in and fully implement it, could prove more useful and composable. From what I understand it, neither of those previously suggested approaches work with priorities. Instead, the one @roberth suggested transforms a default value, while the one by @babbaj transforms the value of the current priority, which introduces more complexity and problems than it solves.
This is why I think if we were to introduce a function like this, the easiest solution while still being plenty powerful is to have it transform the merged value of priority below the one we're assigning (i.e. `mkForceWith` takes as an argument the merged value if priority was restricted to 51, etc)
