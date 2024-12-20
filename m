From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: fix ebook conversion missing config_binariesdir setting
Date: Fri, 20 Dec 2024 17:15:50 +0000
Message-ID: <366642.c2557412667@nixpkgs.nixlore.dev>
In-Reply-To: <366642@nixpkgs.nixlore.dev>
References: <366642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366642#issuecomment-2557412667
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `config_converterpath` still necessary?

Good question!  From a code analysis, yes.  If `config_binariesdir` was changed through the admin web UI, it would automatically detects the presence of the ebook-convert binary and populate `config_converterpath` -- but because this module is doing the configuration straight in the SQLite database this codepath won't be invoked.
