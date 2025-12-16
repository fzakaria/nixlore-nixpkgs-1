From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: crash when displaying Unicode characters
Date: Tue, 16 Dec 2025 15:55:24 +0000
Message-ID: <384729.c3661249831@nixpkgs.nixlore.dev>
In-Reply-To: <384729@nixpkgs.nixlore.dev>
References: <384729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384729#issuecomment-3661249831
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: This might be resolved in upstream!

I recently switched `wezterm` to `nixpkgs-unstable` and the crash seems to be resolved, even though it was replaced with lagginess when displaying those codepoints.

Taking this command:
```
wezterm ls-fonts --codepoints '1e13b,119a2,1ee27,10032,1d2c6,1f6e7,11d6a,1b150,1ee67,101a0,1083c,11d68,1bc96,fdc8,725e,48e5,9942,10b9b,1ee59,4f53,7b80'
```

I was able to observe that:
- `wezterm 0-unstable-2025-05-18` crashes with the command above
- `wezterm 0-unstable-2025-10-14` does not

This was even after following the suggestions above of installing extra fonts for `wezterm` to use as a fallback, as these codepoints seem to be even outside the range of those fonts (I'm experimenting with some weird values in a project).

----

Interesting that these logs are now shown in the newer version:
```
16:50:10.520  ERROR  wezterm_toast_notification::macos > requestAuthorization status=NO The operation couldn’t be completed. (UNErrorDomain error 1.) None. Note that the application must be code-signed for UNUserNotificationCenter to work
16:50:10.520  ERROR  wezterm_toast_notification::macos > notif failed The operation couldn’t be completed. (UNErrorDomain error 1.) None. Note that the application must be code-signed for UNUserNotificationCenter to work
```

I did also spot some references to the notification center stuff in the crash log in the OP.  
So it might have been a different underlying issue that was just triggered by this font error.

Maybe WezTerm attempts to show a notification for the error, and was not correctly handling failures when doing so? (apparently something related to code-signing being required)
