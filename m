From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.cmp-tabby: init at 2023-11-21
Date: Tue, 23 Jan 2024 04:27:10 +0000
Message-ID: <281796.c1905271801@nixpkgs.nixlore.dev>
In-Reply-To: <281796@nixpkgs.nixlore.dev>
References: <281796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281796#issuecomment-1905271801
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this update seems to have broken chadtree for me.

Right now my setup fails at runtime with:
```
/nix/store/wwqk7sib9mpzpwmzqi37zkn5h7nfajjw-python3-3.11.7-env/bin/python3.11: No module named chadtree
Error detected while processing function CHADon_exit:
line    1:                                                                                                                                      
CHADTree EXITED - 1
```

I'm trying to work out what exactly went wrong, but a bisect puts it on 02cf44d84292d34122ff71ba7567c7eb6513a5ec. If I manually revert chadtree in `generated.nix` from https://github.com/ms-jpq/chadtree/commit/d0c6bdd9588fe8514b5ba270e8b7c8d55e42fd05 to https://github.com/ms-jpq/chadtree/commit/aed5de7cfe2238df4cd9aa4ac023cdde0db243b2 everything works as expected again, so it does seem to just be that update.

Looking, it appears that there was only one commit there: https://github.com/ms-jpq/chadtree/commit/d0c6bdd9588fe8514b5ba270e8b7c8d55e42fd05 itself. And that does this:

```diff
@@ -100,6 +100,7 @@ local start = function(deps, ...)
   }
   local params = {
     cwd = cwd,
+    env = {PYTHONSAFEPATH = "1", PYTHONPATH = cwd},
     on_exit = "CHADon_exit",
     on_stdout = (function()
       if deps then

```

Which presumably has only detrimental value to Nix users. I wonder if it would be OK to just manually revert that specific update for now? Not really sure what the best way to handle this would be. I'll go raise an issue upstream too. Edit: Maybe not, since it seems the way you're supposed to use this upstream is with a virtualenv. There might be a nicer workaround.
