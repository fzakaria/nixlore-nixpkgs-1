From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Sun, 27 Apr 2025 09:52:07 +0000
Message-ID: <402115.c2833360352@nixpkgs.nixlore.dev>
In-Reply-To: <402115@nixpkgs.nixlore.dev>
References: <402115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402115#issuecomment-2833360352
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I wonder if non critical patches like this should be included in Nixpkgs. Is this needed for a specific package in Nixpkgs that depends directly upon `file`? If not, I tend to advise you to applying it in your private OS configuration..

```nix
self: super: {
  file-patched = super.file.overrideAttrs(old: {
    patches = old.patches or [] ++ [
      (super.fetchpatch {
        url = "...";
        hash = "...";
      })
    ];
  });
}
```

And naturally use `file-patched` in your `systemPackages`.. Note that this allows you to also use `fetchpatch`.
