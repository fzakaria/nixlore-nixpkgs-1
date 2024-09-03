From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_rqbit_6.0.0_=E2=86=92_7.0.1?=
Date: Tue, 03 Sep 2024 10:53:05 +0000
Message-ID: <339231.c2326220290@nixpkgs.nixlore.dev>
In-Reply-To: <339231@nixpkgs.nixlore.dev>
References: <339231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339231#issuecomment-2326220290
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason im not just updating this myself, which i could since im a maintainer, is that there is something new in the builld process that throws me for a loop. 

Specifically, 7.0.0 added a UPNP Server which needs nodejs and typescript to present to build the Rust Crate. So we need to change the package.nix in a way where the rust build can build a npm package within itself. And im just too new to Nix to understand what to do.

I got as far as adding nodejs and typescript to the native build inputs, but when i build it after that i get a bunch of TS errors: 
```
       >   error TS2688: Cannot find type definition file for 'react-dom'.
       >     The file is in the program because:
       >       Entry point for implicit type library 'react-dom'
       >   error TS2688: Cannot find type definition file for 'warning'.
       >     The file is in the program because:
       >       Entry point for implicit type library 'warning'
```
