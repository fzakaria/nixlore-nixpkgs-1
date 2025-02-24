From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: crash when displaying Unicode characters
Date: Mon, 24 Feb 2025 11:19:44 +0000
Message-ID: <384729.c2678120538@nixpkgs.nixlore.dev>
In-Reply-To: <384729@nixpkgs.nixlore.dev>
References: <384729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384729#issuecomment-2678120538
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue in the end is this [behavior](https://wezterm.org/config/fonts.html#fallback) from Wezterm:

> If none of the fonts in the fallback list (including WezTerm's default fallback list) contain a given glyph, then wezterm will resolve the system fallback list and try those fonts too. If a glyph cannot be resolved, wezterm will render a special "Last Resort" glyph as a placeholder. You may notice the placeholder appear momentarily and then refresh itself to the system fallback glyph on some systems.

For the bug described in the OP, I can see Wezterm rendering a placeholder before crashing. So I think the issue is Wezterm trying to load the system font as a fallback and failing, probably because we use fontconfig from Nixpkgs and this is causing some issues.
