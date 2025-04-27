From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Sun, 27 Apr 2025 12:53:08 +0000
Message-ID: <379534.c2833444921@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2833444921
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke orgzly's android env:

https://github.com/orgzly-revived/orgzly-android-revived/blob/dee9cfbdf824e6796257ff7566479fb16193a824/flake.nix#L23-L41

I narrowed it down to this happenening when more than one ndk version is declared:

```
ln: failed to create symbolic link 'ndk/28.0.13004108/ndk-bundle': Permission denied
```

28 is not one of the declared ones, so I assume it's the version in nixpkgs

I'm not sure whether you're still supposed to declare all of what orgzly declares here; I don't know the androidenv code. If not, this should probably also be said in the release notes.
