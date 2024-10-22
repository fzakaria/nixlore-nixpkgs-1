From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sqlite-lua: fix postPatch
Date: Tue, 22 Oct 2024 12:51:55 +0000
Message-ID: <350354.c2429202043@nixpkgs.nixlore.dev>
In-Reply-To: <350354@nixpkgs.nixlore.dev>
References: <350354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350354#issuecomment-2429202043
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arf the git history is polluted by a commit `fruzzy: fix nim compiler to nim1` that seems to reformat the file as well :/ anyway good chance is it's silly me who wrote that.
For information, the plan is to stop patching the module and instead have the neovim wrapper collects the plugins `X,passthru.initLua` and autoadd them to the wrapper (if the user enabled the option). 
This is for after the release though so your fix is welcome.

Would you mind adding a test that tries to load the shared library ?    maybe `nvimRequireCheck` is enough ?
