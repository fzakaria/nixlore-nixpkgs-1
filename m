From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Sun, 27 Apr 2025 14:10:58 +0000
Message-ID: <402115.c2833478498@nixpkgs.nixlore.dev>
In-Reply-To: <402115@nixpkgs.nixlore.dev>
References: <402115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402115#issuecomment-2833478498
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an overlay you can start using right now:

```nix
self: super: {
  yazi = super.yazi.override {
    yazi-unwrapped = super.yazi-unwrapped.override {
      file = super.file.overrideAttrs(old: {
        patches = old.patches or [] ++ [
          (super.fetchpatch {
            url = "...";
            hash = "...";
          })
        ];
      });
    };
  };
}
```

Untested, but should work. TBH Now that I read that upstream comment (https://github.com/sxyazi/yazi/issues/2536#issuecomment-2755598503) mentioning Arch Linux has included this patch, I consider maybe we should merge this PR never the less. Also, trying to weight this myself, the bug report seems pretty severe, although it is classified as a 'minor' bug. Maybe @txkyel you could nudge upstream to release a new version? By writing a comment in that issue.
