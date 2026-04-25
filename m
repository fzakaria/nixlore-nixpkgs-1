From: "camas" <camas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Sat, 25 Apr 2026 18:59:09 +0000
Message-ID: <344911.c4320336713@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-4320336713
X-GitHub-Login: camas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround:

Go through the login process until you get the `x-github-desktop-dev-auth://oauth?...` link
Take code and state from that
Open dev console in github desktop (Ctrl+Shift+I)
Replace code and state then run
```javascript
require('electron').ipcRenderer.emit('url-action', {}, {
  name: 'oauth',
  code: 'hexcodehere',
  state: 'hex-uuid-state-here',
})
```
