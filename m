From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 16:36:38 +0000
Message-ID: <385143.c2907931127@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2907931127
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your point but disagree with it.

First, we already provide options that people should basically never use, like `users.users.<name>.password`. So we already have options worse than literally whatever we could implement here, and I still don't understand why we haven't removed it in favor of hashedPassword yet. There is a much worse argument against this option and a very simple replacement… yet desyncs already have more warnings everywhere in the docs than it has.

Also, I'll argue that nixos is already only for people who can handle it with due care. The default setup is a folder in /etc/nixos; and if you `rm` a file there you can break your system and make it very hard to recover. That's why everyone is having it inside git, because we want to remember old configurations.

This is basically the same: it's only a tool, and I'd argue it's very far from the sharpest tool in the nixos module system. I've been using desyncs for matrix and home-assistant outside of containers for literally four months, which is literally the only thing everyone has been scared of related to this PR. I have literally not once had any issue with the fact that desyncs are not in sync. Before starting that, alerting was red on my servers for weeks at a time because these packages were failing — a silent failure for anyone who does not have alerting setup, but that will leave their machines vulnerable to already-patched security vulnerabilities. (Sure, packages were being fixed, but it alternated between one and the other, and sometimes other packages that I don't remember because they were not repeat offenders)

So I do think that this tool is very blunt, even though it's made to appear sharp as a razor. But it does have a special shape, perfect for problems that literally no other tool could handle.
