From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: replace 'text' with structured PAM rules
Date: Sun, 04 Jan 2026 22:37:48 +0000
Message-ID: <420889.c3708489773@nixpkgs.nixlore.dev>
In-Reply-To: <420889@nixpkgs.nixlore.dev>
References: <420889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420889#issuecomment-3708489773
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed a second branch ([`pam_use_rules_option_explained`](https://github.com/NixOS/nixpkgs/compare/master...Majiir:nixpkgs:pam_use_rules_option_explained)) which breaks apart the last commit into more easily reviewed steps. Some of these steps are performed by regex replacement, so you can inspect the regex or a sample of the diff and have confidence in the whole commit. Other changes were done manually, but these are easier to review by hand. The two branches are identical ([diff](https://github.com/Majiir/nixpkgs/compare/pam_use_rules_option..pam_use_rules_option_explained)). The smaller steps are not always valid states, but it should show the transformation clearly.

For comparing the generated files, I often do something like this:

```
git checkout master
nixos-rebuild build
mv result result-old
git checkout with-pam-patch
nixos-rebuild build
diff -r result-old/etc/pam.d result/etc/pam.d
```

Some changes are expected, since the structured rules produce PAM files with a different format than the manual `text`. But aside from whitespace, comments and module paths, the rules should be identical.
