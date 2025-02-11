From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.marus25.cortex-debug: init at 1.6.10
Date: Tue, 11 Feb 2025 14:27:46 +0000
Message-ID: <380416.c2650984358@nixpkgs.nixlore.dev>
In-Reply-To: <380416@nixpkgs.nixlore.dev>
References: <380416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380416#issuecomment-2650984358
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol Sounds good - it seems like that would be a better default for most packages rather than not being picked up by the updater bot. The docs say
> 
> "Move extension to a discrete directory whenever the extension needs extra parameters/packages (at top of the file) or other files (such as patches, update script, components). Global index file parameters/packages should be utilities shared by many extensions. Extension specific parameters/packages should not be in the global index page."
> 
> which implies to me that the default method to add a vscode-extension is to put it in the global index file (default.nix I assume?) and to only create a separate dir if you're doing something special.
> 
> Would it make sense to update the docs to say the default way to add a vscode-extension is by putting it into its own directory so that the update bot picks it up? Is there a good reason to add an extension into default.nix at all? It seems like the reason would have to be that both:
> 
>     1. The package is not doing anything special, i.e. no extra dependencies or overrides or additional config. AND
> 
>     2. The package should not be picked up by the update bot.
> 
> 
> This seems like a minority of cases. Thoughts?

The only reason that push me to have a specific directory for an extension is to be able to be picked up by the update bot.

IMO, the other reasons might be valid, but since the update bot doesn't update extensions that are in `pkgs/applications/editors/vscode/extensions/default.nix`, it's pointless to continue using that file.
