From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Wed, 26 Mar 2025 08:01:13 +0000
Message-ID: <386708.c2753524319@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#issuecomment-2753524319
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the great suggestion @ToasterUwU! I'd probably do something unnecessarily harder (like implementing the file picker dialog and probably a conf file so that it'd be saved).

But since this is something that is *hidden* in the build script I'm thinking of adding something like `zenity` to the package and making a wrapper script. It would check if the default folder exists and if it does not it would make a simple popup notifying the user that they either have to start the game at least once or they have to set the variable.

```
Default journal folder was not found!
If you're not using Steam (or use a custom library, set the CUSTOM_JOURNAL_LOCATION environment variable to the correct path.

You have to be in game at least once for the path to exist. 
``

Without something like this I think that basically no one would know about this setting.
