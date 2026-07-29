From: "missing-atabey" <missing-atabey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Wed, 29 Jul 2026 09:33:49 +0000
Message-ID: <344911.c5115834147@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-5115834147
X-GitHub-Login: missing-atabey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Found a workaround:
> > Go through the login process until you get the `x-github-desktop-dev-auth://oauth?...` link Take code and state from that Open dev console in github desktop (Ctrl+Shift+I) Replace code and state then run
> > require('electron').ipcRenderer.emit('url-action', {}, {
> > name: 'oauth',
> > code: 'hexcodehere',
> > state: 'hex-uuid-state-here',
> > })
> 
> instructions unclear what code state? where in the console? what code to replace?

Okay so after having dealt with this issue and tinkered a bit, I managed to get it fixed with what @camas mentioned, which is to go through the login process until it shows:

> You are being redirected to the authorized application.
>If your browser does not redirect you back, please visit this setup page to continue.

You are going to copy the code provided by @camas 

```
require('electron').ipcRenderer.emit('url-action', {}, {
name: 'oauth',
code: 'hexcodehere',
state: 'hex-uuid-state-here',
})
```

and replace the values in that code that say _"hexcodehere"_ and _"hex-uuid-state-here"_ with the actual code and state values that are contained in the url. they are fairly easy to spot. for example these would be the values in bold:

>x-github-desktop-dev-auth://oauth?code=**abcd00000**&state=**abc0000-0000-0000-0000-00000**

Once you replace the values in the code snippet you will launch developer tools in github desktop with _"Ctrl+Shift+i"_. Head over to the console tab and in the console tab you will paste the code you modified. It should go through.

Now, you might get a _"github desktop name is not activatable"_ error. That can be solved with **_gnome-keyring or kwallet_** being installed and set up. I didn't have it as I've been setting up a rather minimal system from the ground up but after setting myself up with kwallet and all needed additional connecting bits and pieces it went through
