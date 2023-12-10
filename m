From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 18:27:37 +0000
Message-ID: <273220.c1849043119@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1849043119
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meanwhile, nothing stops you from creating a totally pseudonymous github account, add this account to `maintainer-list.nix` and be done with it. The goal here is not to exclude anybody but to create tools and automations to keep the high expectancy of what the maintainer role should be. In my honest opinion, and given what I just said about the possibility you have to contribute under a pseudonyme (you would not be the first un the community to have a throwable github account for your nixpkgs contributions), it is clearly more valuable for the community to have automations around security and packages update work than allowing people to leave the `github` field empty on the `maintainer-list.nix` file when all that information is already findable on the git repository.

Regarding "already findable": I wanted to avoid having to lecture about this again, but if Europeans should be able to participate, we should honour the GDPR, which enforces a concept called "purpose limitation". Just because you found a way to obtain some piece of information on a person does not mean it may be used for arbitrary purposes.

But if I understand you correctly, you would be fine with throwaway Github accounts being used in the maintainer record. If we can all agree on this, a workable solution might be to have a `/dev/null` Github maintainer entry instead, which tells Ofborg not to ping. This reduces the strain on Github which would not have to process all the pings no one reads anyway, and everyone is happy. I actually suggested something like this earlier this day: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848955509. If we do so, I think it's important to clearly document this feature so no one would accidently think it's mandatory to add a real Github account.
