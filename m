From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Wed, 31 Jul 2024 20:21:24 +0000
Message-ID: <307132.c2261383650@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#issuecomment-2261383650
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this on some Intel hardware and it seems to work properly for me, minus some bugs that are definitely upstream problems, like difficulties interrupting profile runs, and issues with showing source in comparison view when the sources are different (busted lol, but not surprising). Thank you for packaging this; I had made some abortive attempts to package it earlier involving FHS envs (in which their executable would `ud2` SIGABRT for unknown reasons) and their installer being very broken and FHS envs being kind of busted inside builders that I could throw away after finding your PR.

Maybe the `vtune-sepdk` package should be called `intel-oneapi-vtune-sepdk` or idk. It's confusing that it's not at least prefixed `intel`.
