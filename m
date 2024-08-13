From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: avoid dashes in specialisation names
Date: Tue, 13 Aug 2024 15:19:59 +0000
Message-ID: <334379.c2286515697@nixpkgs.nixlore.dev>
In-Reply-To: <334379@nixpkgs.nixlore.dev>
References: <334379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334379#issuecomment-2286515697
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are users with dashes in their specialisation names. Just making it so our tests don't use dashes doesn't help them. Those users will have older generations that they don't want to GC that will trigger the errors because those live outside of the new assertion.

We need to fix the actual problem and support dashes in specialisation names. This seems like *entirely* the wrong appraoch to me.
