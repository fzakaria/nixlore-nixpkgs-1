From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.ini: disable merging as list by default
Date: Fri, 04 Oct 2024 15:47:30 +0000
Message-ID: <346299.c2393996974@nixpkgs.nixlore.dev>
In-Reply-To: <346299@nixpkgs.nixlore.dev>
References: <346299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346299#issuecomment-2393996974
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd make sense to keep this option as opt-in even though it's a breaking change. Mainly because it should only break the cases where:

1. Someone was accidentally merging atom settings without using something like `lib.mkForce`, which is what this PR intends to fix
2. Someone was querying an atom setting from `config` and working around the fact that it would return a list
3. Someone was merging an atom and a list on a setting that expected a list
