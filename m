From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: Fix GameMode not being detected
Date: Sun, 31 Mar 2024 10:26:43 +0000
Message-ID: <299304.c2028629183@nixpkgs.nixlore.dev>
In-Reply-To: <299304@nixpkgs.nixlore.dev>
References: <299304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299304#issuecomment-2028629183
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> observation: enabling this flag without gamemode running system-wide causes a substantial amount of logspam when viewing the settings page, if you have the launcher's gamemode option enabled, along the lines of:
> 
> ```
> GameMode ERROR: D-Bus error: Could not call method 'RegisterGame' on 'com.feralinteractive.GameMode': The name com.feralinteractive.GameMode was not provided by any .service files
> gamemodeauto: D-Bus error: Could not call method 'RegisterGame' on 'com.feralinteractive.GameMode': The name com.feralinteractive.GameMode was not provided by any .service files
> GameMode ERROR: D-Bus error: Could not call method 'UnregisterGame' on 'com.feralinteractive.GameMode': The name com.feralinteractive.GameMode was not provided by any .service files
> gamemodeauto: D-Bus error: Could not call method 'UnregisterGame' on 'com.feralinteractive.GameMode': The name com.feralinteractive.GameMode was not provided by any .service files
> ```

This was one of my concerns, enabling GameMode in the package without it being enabled system-wide has some bad effects (see https://github.com/NixOS/nixpkgs/pull/299304#issuecomment-2027503619).
