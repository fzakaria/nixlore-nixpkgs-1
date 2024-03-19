From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Tue, 19 Mar 2024 18:49:44 +0000
Message-ID: <296127.c2007900938@nixpkgs.nixlore.dev>
In-Reply-To: <296127@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#issuecomment-2007900938
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I had to set (one or both) to use the right servers (prod) for the app
>
> How do you determine that?

Without both I get a white window and
```
[2024-03-18 00:34:50.430] [error] getSessionID TypeError: Invalid URL
    at new URL (node:internal/url:775:36)
    at t.getSessionID (/nix/store/sk9qmbzdw5y9mbi9rpf2rijz3arj475n-protonmail-desktop-1.0.0-beta/share/app.asar/.webpack/main/index.js:8:233403)
    at WebContents.<anonymous> (/nix/store/sk9qmbzdw5y9mbi9rpf2rijz3arj475n-protonmail-desktop-1.0.0-beta/share/app.asar/.webpack/main/index.js:8:215442)
    at WebContents.emit (node:events:514:28)
```
in the log, with only "ELECTRON_FORCE_IS_PACKAGED" with value "1" it seems to still work (quick test, login, sent one test-mail) works.

One issue I found in the test is that the window is somehow cut at the bottom which e.g. does not let you reach the send button easily. Will confirm if that's a gnome/packaging/general issue:

![Screenshot from 2024-03-19 19-47-55](https://github.com/NixOS/nixpkgs/assets/17243347/82ab7e29-622c-4e9e-b015-e3fdc245e45f)
