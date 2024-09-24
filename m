From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Tue, 24 Sep 2024 19:17:36 +0000
Message-ID: <339384.c2372143005@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2372143005
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey by "startup app path issue", take a look at the linked issue under `#3`. The autostart entry faces a similar problem to what was fixed in the ts file. 

I'm thinking instead of replacing the return statement, create a git patch to replace the [two](https://github.com/bitwarden/clients/blob/3646214a0f8ea069fd01a982a0fdd86035c38646/apps/desktop/src/main.ts#L220-L223) [instances](https://github.com/bitwarden/clients/blob/3646214a0f8ea069fd01a982a0fdd86035c38646/apps/desktop/src/main/messaging.main.ts#L123-L125) of `app.getPath("exe")` with a string that can be substituted with the correct static path instead. I think using git to construct the patch allows us to better home in on the exact location we want to patch. 

Alternatively, I'm thinking, in this case, we could even do a find replace of all code in the repo for `app.getPath("exe")` and replace that with the static path. This would fix future uses as well.
