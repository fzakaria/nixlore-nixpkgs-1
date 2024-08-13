From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: avoid dashes in specialisation names
Date: Tue, 13 Aug 2024 15:57:00 +0000
Message-ID: <334379.c2286595410@nixpkgs.nixlore.dev>
In-Reply-To: <334379@nixpkgs.nixlore.dev>
References: <334379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334379#issuecomment-2286595410
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main point is that simply asserting that no specialisation has a dash in its name doesn't actually fix problems for users. Their old generations will still generate errors during `nixos-rebuild` as the `systemd-boot-builder.py` processes the old generations' specialisations.

@JulienMalka @Mic92 If we can't *fix* this problem, then I think we have to revert boot counting again until we think of something that works.

My *extremely crude* solution is to base64 encode specialisation names in the file name to make it easy to match correctly. This would work correctly but is really ugly because the file names become incomprehensible. I think we need something of similar nature, but preferably less ugly; i.e. just something that removes the dashes in a reversible way.
