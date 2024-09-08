From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 00:27:19 +0000
Message-ID: <331150.c2336493646@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2336493646
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I noted, is that the patch targets packages/Avalonia/AvaloniaBuildTasks.targets, however that file is unpacked at build/ and buildTransitive/.

It looks like the one in `build/` is being patched, but not the one in `builtTransitive/`.

`nexusmods-app` does build for me on your branch, but fails to start the GUI when run.  No output and no error code.

I thought the patch was meant to fix a build failure?

Also, don't think I'd bother trying to apply a patch meant for the source repo to the contents of the nupkg.  I'd probably script the translations, or at least adapt the patch.  If you have to apply it in two places, it'll get even uglier.
