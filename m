From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.Nvim-R: init at 2023-11-16
Date: Sun, 26 Nov 2023 00:33:26 +0000
Message-ID: <268384.c1826453221@nixpkgs.nixlore.dev>
In-Reply-To: <268384@nixpkgs.nixlore.dev>
References: <268384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268384#issuecomment-1826453221
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using home-manager, but I just didn't find a way to get the vimPlugins.Nvim-R from my fork into it, but I seemed to have found a way by creating my own neovim override package based on example from https://nixos.org/manual/nixpkgs/stable/#vim, so that's good anyway :).

I managed to test this and the functionality looks good as far as I can tell. I was able to create a repl and send lines to it, and everything I would expect the plugin to do (though I of course haven't managed to test everything, just the basics). I also didn't manage to test the completion stuff as nixpkgs missed some dependencies, but this is just extra functionality for the package and not the core of it (most people probably use lsp that completion anyway).

The only thing I saw was that it prompted for installation of `nvimcom`, which I just accepted and everything worked fine, but this is perhaps not true to the nix-philosophy as it installed some R package in the home directory I think. `nvimcom` as far as I understand it is some R library which is needed for proper usage of this plugin, however this is not packaged for nix. If it was packaged though I'm not sure if this should be a required dependency anyway as then we would need also to bring in R as a dependency, which imo isn't really needed (I for example want to have R installed via direnvs), but maybe there are different views about this :)
