From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter323` does not actually provide the beta version
Date: Sat, 22 Jun 2024 17:39:38 +0000
Message-ID: <321798.c2184124751@nixpkgs.nixlore.dev>
In-Reply-To: <321798@nixpkgs.nixlore.dev>
References: <321798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321798#issuecomment-2184124751
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what happened now. I just changed the flutter version in `buildInputs` of my flake.nix. However, I didn't think to change

```
FLUTTER_ROOT = flutter;
DART_ROOT = "${flutter}/bin/cache/dart-sdk";
```

to

```
FLUTTER_ROOT = flutter323;
DART_ROOT = "${flutter323}/bin/cache/dart-sdk";
```

Now everything works, thanks for your help.
