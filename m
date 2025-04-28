From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Mon, 28 Apr 2025 13:44:20 +0000
Message-ID: <402318.c2835298004@nixpkgs.nixlore.dev>
In-Reply-To: <402318@nixpkgs.nixlore.dev>
References: <402318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2835298004
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the problem that I am hitting has been reported upstream already: https://bugs.astron.com/view.php?id=622

TLDR: It depends on how you call file / libmagic, whether zip files are detected correctly.

Simple example on this branch:

This one returns "data":
```
cat any.zip | file -
```

while this one works and returns zip file info:

```
file any.zip
```

@txkyel you wrote the following in the other PR:

> This is required for yazi which depends on file to classify zip files for extraction or previews. I had found this upstream ticket mentioning applying a patch to file or to downgrade to 5.45 https://github.com/sxyazi/yazi/issues/2536#issuecomment-2755598503. If there's a method to apply the patch for file or downgrade to 5.45 without having to rebuild a bunch of its dependencies I can apply it to my private configuration.

Did you only take this info from the PR or did you test `yazi` with this patch to file applied? Does it recognize zip files again?

I'm not sure whether we should proceed with this rather incomplete fix at this time.
