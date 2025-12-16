From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: crash when displaying Unicode characters
Date: Tue, 16 Dec 2025 16:09:43 +0000
Message-ID: <384729.c3661313349@nixpkgs.nixlore.dev>
In-Reply-To: <384729@nixpkgs.nixlore.dev>
References: <384729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384729#issuecomment-3661313349
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wezterm/wezterm/issues/6731 Has more info actually. Seems to be related to code-signing. Better error handling was probably introduced in the meantime to handle this case.

---

In any case, for anyone that does not wish to switch to `homebrew`-based installations of `wezterm`, this works around the issue by not spawning a notification at all ([docs](https://wezterm.org/config/lua/config/warn_about_missing_glyphs.html)):

```
config.warn_about_missing_glyphs = false
```

This works for both the older and newer version I listed above - the command no longer crashes the old version, and the error logs no longer show up for the newer version.

---

Also, as per comments from the maintainer in the linked issue, I do not think that the "upstream fix" will be done - so this workaround seems like the best option, unfortunately.
