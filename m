From: "LiviaMedeiros" <LiviaMedeiros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Sun, 17 Nov 2024 20:00:30 +0000
Message-ID: <355919.c2481508391@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2481508391
X-GitHub-Login: LiviaMedeiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we should indeed skip this test in case of `EACCES` since it identifies just as `Linux`, however normally this error shouldn't happen.

Does the following JS snippet throw?
```js
const os = require('node:os');
console.log(`initial priority: ${os.getPriority()}`);
console.log(`setting priority: ${os.constants.priority.PRIORITY_LOW}`);
os.setPriority(os.constants.priority.PRIORITY_LOW);
console.log(`new priority: ${os.getPriority()}`);
```
Or this in command line?
```bash
nice
renice --priority 19 $$
nice
```
