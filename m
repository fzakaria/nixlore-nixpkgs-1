From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: ensure latest plugins are used
Date: Tue, 26 Dec 2023 10:33:28 +0000
Message-ID: <275520.c1869444397@nixpkgs.nixlore.dev>
In-Reply-To: <275520@nixpkgs.nixlore.dev>
References: <275520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275520#issuecomment-1869444397
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback, @ajs124 and @fpletz! Thanks to your configuration snippets with only the basename, I dared to look into Claws Mail's configuration parser and, as it turns out, it already has some logic for plugin loading outside the expected default path. Thus, it came down to a one-line-patch.

I have changed the commit message accordingly and updated the description above in the PR.

  Old description
Our claws-mail package contains all built plugins next to the (already wrapped) claws-mail binary.

The user's ~/.claws-mail/clawsrc configuration file is being generated through Claws Mail's GUI and references the loaded plugins by their full path. After a package update, the new claws-mail binary will be used,
but the configuration still points to the old plugins. This will result in either outdated and potentially
vulnerable plugins being loaded or Claws Mail complaining about their absence after the GC was used.

This fix adds another "--run" clause to the already used wrapper to substitute all loaded plugin paths on startup by a small awk script.

  New description
Our claws-mail package contains all built plugins next to the (already wrapped) claws-mail binary.

The user's `~/.claws-mail/clawsrc` configuration file is being generated through Claws Mail's GUI and might references the loaded plugins by their full path. Please note, older versions of Claws Mail seems to have
written only the plugin's basename to the config.

After a package update, the new claws-mail binary will be used, but the configuration might still points to the old plugins by their absolute path. This will result in either outdated and potentially vulnerable plugins being loaded or Claws Mail complaining about their absence after the Nix Store was cleaned by its Garbage Collection.

This patch uses the already implemented `plugin_load_in_default_dir` function from Claws Mail when loading
the plugins from the configuration file. By doing so, Claws Mail looks for a plugin with the basename from
the configuration in the current plugin directory.

Testing this with different configurations seems to work.

Loading the valid plugin `pgpcore.so` specified in any of the following variants succeeded with the same debug log below.
- Base name- `pgpcore.so`
- Correct absolute path: `/nix/store/rk7yfmmsac6lll1qdl6vlxyamhnl9cpy-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so`
- Outdated absolute path: `/nix/store/2wkg13m98n59sh5m9x8757x5c3ka49cn-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so`
- Invalid absolute path: `/nix/store/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so`

The debug output was always:
> plugin.c:390:trying to load pgpcore.so in default plugin directory /nix/store/rk7yfmmsac6lll1qdl6vlxyamhnl9cpy-claws-mail-4.2.0/lib/claws-mail/plugins/
> plugin.c:454:trying to load `/nix/store/rk7yfmmsac6lll1qdl6vlxyamhnl9cpy-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so'
> [...]
> plugin.c:528:Plugin PGP/Core (from file /nix/store/rk7yfmmsac6lll1qdl6vlxyamhnl9cpy-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so) loaded

However, specifying an absent plugin, e.g., `pgpgore.so`, will result in silently aborting the loading procedure, as Claws Mail would do without the patch.

Please feel free to take another look.
