From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Fri, 10 Nov 2023 19:40:16 +0000
Message-ID: <265964.c1806333989@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1806333989
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil how would you feel about having `lib.fileset.difference` implicitly handle missing files in its second argument?  It's used for filtering out files you _don't_ want, so I'm not sure when you'd ever care that they didn't exist, and otherwise IIUC you need to `lib.fileset.difference set (lib.unions (map lib.fileset.maybeMissing [ … ]))`, which is pretty boilerplate-y.  I'd understand if it felt like too much magic to you, though.
