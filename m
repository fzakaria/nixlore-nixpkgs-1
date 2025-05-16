From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udevCheckHook: init
Date: Fri, 16 May 2025 14:18:16 +0000
Message-ID: <407629.r2846786279@nixpkgs.nixlore.dev>
In-Reply-To: <407629@nixpkgs.nixlore.dev>
References: <407629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407629#pullrequestreview-2846786279
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the shellcheck output:

```
❯ shellcheck pkgs/by-name/ud/udevCheckHook/hook.sh

In pkgs/by-name/ud/udevCheckHook/hook.sh line 1:
udevCheckHook() {
^-- SC2148 (error): Tips depend on target shell and yours is unknown. Add a shebang or a 'shell' directive.


In pkgs/by-name/ud/udevCheckHook/hook.sh line 9:
        if [ -d "${!outputBin}/$path/udev/rules.d" ]; then
                 ^-----------^ SC2154 (warning): outputBin is referenced but not assigned.

For more information:
  https://www.shellcheck.net/wiki/SC2148 -- Tips depend on target shell and y...
  https://www.shellcheck.net/wiki/SC2154 -- outputBin is referenced but not a...
```

Perhaps we could ignore[^1] those two issues with a comment?

[^1]: https://github.com/koalaman/shellcheck/wiki/Ignore
