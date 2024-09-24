From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Tue, 24 Sep 2024 22:35:29 +0000
Message-ID: <339384.c2372506673@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2372506673
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright @alexyao2015 @amarshall I've changed # 3 to replace all instances of `app.getPath("exe")` with the wrapper script path instead of just the one instance of `return this.exePath`, as suggested by alexyao. Now both the native messaging manifest file and the autostart desktop entry are correct. I used a global find/replaced in src/, but I'd be happy to do a more manual approach instead; in that case I'd make a patch that replaces two current `app.getPath("exe")` usages with  `@out@/bin/bitwarden` and uses a substituteAllInPlace on them. LMK if you'd prefer that instead. 
@jamesbirtles if you could test this again too that would be great, though I'm (fairly) confident this is done correctly :P
