From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2023-04-10 -> nightly-2024-02-09
Date: Fri, 02 Feb 2024 18:58:49 +0000
Message-ID: <282460.c1924500525@nixpkgs.nixlore.dev>
In-Reply-To: <282460@nixpkgs.nixlore.dev>
References: <282460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282460#issuecomment-1924500525
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using this branch to build a newer ruffle_desktop and it built fine, but I got an error on startup: `Library libxkbcommon-x11.so could not be loaded.`.  AFAICT, this is dynamically loaded at runtime but not used at all in the build process.

Adding a dependency on libxkbcommon along with the following patchelf line fixed it for me.
```
  preFixup = ''
    ${patchelf}/bin/patchelf $out/bin/ruffle_desktop --add-needed libxkbcommon-x11.so --add-rpath ${libxkbcommon}/lib
  '';
```
I'm not sure if this is me doing something weird or just weirdness in Ruffle; I assume that "Tested basic functionality of all binary files" would have caught this before submitting the PR...
