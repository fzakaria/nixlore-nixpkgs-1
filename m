From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: package with unfree license - option c does not work
Date: Fri, 28 Jun 2024 20:42:50 +0000
Message-ID: <323230.c2197631671@nixpkgs.nixlore.dev>
In-Reply-To: <323230@nixpkgs.nixlore.dev>
References: <323230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323230#issuecomment-2197631671
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your system configuration has nothing to do with the shell; they are two different instances of nixpkgs. You have to follow the directions in the error correctly, you did option b which doesn't apply here.
And if you're going to do a manual `import` call, where you specify the config, then you should specify the config correctly there.

Instead of
```
import <nixpkgs> { config.android_sdk.accept_license = true; }
```
use
```
import <nixpkgs> { config = { allowUnfree = true; android_sdk.accept_license = true; }; }
```
