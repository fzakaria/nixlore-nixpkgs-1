From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Thu, 21 Nov 2024 00:52:18 +0000
Message-ID: <352277.c2489841671@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2489841671
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though there are no build failures, there are many false positives (script still exits with "everything was ok" if only one of the options succeed), see for example `vimPlugins.cheatsheet-nvim`:
> 
> ```
> ======================================================
> Require check succeeded for the following modules:
>   - cheatsheet.utils
> All lua modules were checked.
> 
> Require check failed for the following modules:
>   - cheatsheet
>   - cheatsheet.config
>   - cheatsheet.telescope.actions
>   - cheatsheet.telescope.init
>   - telescope._extensions.cheatsheet
> ======================================================
> ```

By design, the brief smoke test is not intended to guarantee the validity of a module solely through random checks. Instead, it is implemented to ensure that only a single passing element is required, and build logs or output can be utilized to identify potential issues. The primary concern was the risk of false negatives, as optional dependencies and lua configuration might be required. We can specify explicit modules to check when we care about everything passing. Additionally, optional dependencies are not expected to be required for a build to pass, so we don't want to fail a build because of them.

However, if a more stringent approach is desired, failing the build on any failures could be implemented to emphasize the need for careful inspection. This approach would require manual management of the `neovimRequireCheck` configuration for most plugins. Currently, the number of plugins that fail the build due to this approach is approximately 221. I would be in favor of that being a separate effort after this initial work, though. 

Upon reviewing some of the plugins, it may be beneficial to introduce a variable alongside `nvimRequireCheck` to specify modules that should be ignored or skipped. This would allow for the automatic discovery of testing modules while filtering out unwanted ones. This approach would eliminate the need to create a lengthy list of desired modules or outright skip the check, enhancing the overall efficiency and flexibility of the build process.
