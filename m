From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cano: 0.1.0-alpha -> 0.2.0-alpha, modernize
Date: Wed, 07 Aug 2024 07:16:29 +0000
Message-ID: <332828.c2272786932@nixpkgs.nixlore.dev>
In-Reply-To: <332828@nixpkgs.nixlore.dev>
References: <332828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332828#issuecomment-2272786932
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I didn't tested the `--help` only the editor itself, my bad.
It tries to load the manpage from a specific place:
```c
    char *help_page = calloc(128, sizeof(char));
    if (help_page == NULL) CRASH("could not calloc memory for help page");
    snprintf(help_page, 128, "%s/.local/share/cano/help/%s", env, page);
```
Will do a small patch and send pr upstream to have `HELP_PAGE_PATH` as a Makefile setting @CobbCoding1
