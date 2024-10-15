From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swraid: enable it by default
Date: Tue, 15 Oct 2024 18:11:38 +0000
Message-ID: <348134.c2414695200@nixpkgs.nixlore.dev>
In-Reply-To: <348134@nixpkgs.nixlore.dev>
References: <348134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348134#issuecomment-2414695200
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor Huh, I think I've made a mistake. I thought that this was only disabled by default for systemd stage 1, but in fact it's disabled across the board by default since 23.11 (scripted and systemd stage 1 and even stage 2). Given that it's already been disabled by default for two releases, I think we can just leave it as is and close this. Do you agree? I apologize for the confusion.

@arianvp Yes it seems there are a number of problems with our swraid module.

- https://github.com/NixOS/nixpkgs/issues/332096 (fixed by https://github.com/NixOS/nixpkgs/pull/204713)
- https://github.com/NixOS/nixpkgs/issues/210210
- https://github.com/NixOS/nixpkgs/issues/196800

We probably need someone to go through and do some serious fixing up on the module, including the PR in that first bullet point. But that's unrelated to this PR.
