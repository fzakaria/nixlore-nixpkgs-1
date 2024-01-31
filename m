From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpv: 0.36.0 -> 0.37.0
Date: Wed, 31 Jan 2024 00:39:23 +0000
Message-ID: <270691.c1918155469@nixpkgs.nixlore.dev>
In-Reply-To: <270691@nixpkgs.nixlore.dev>
References: <270691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270691#issuecomment-1918155469
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what the man page says on macOS 14. It only signs things if they are in certain places. I don’t know what `--skip-deps` is. It’s not listed in the man page. `-s` is short for `--sign`.

Edit: Given the limited scope, it seems like it should be possible to emulate `--deep` using `find`. There’s a `isMachO` helper that might be useful if the need is to make sure all Mach-O binaries are signed with an ad hoc signature.

> `--deep` **(DEPRECATED for signing as of macOS 13.0)** When signing a bundle, specifies that nested code content such as helpers, frameworks, and plug-ins,  should be recursively signed in turn.
> 
> **Beware:**
> * All signing options will be applied, in turn, to all nested content. This is almost never what you want.
> * _Nested  code  content_ is  a special term that only applies to macOS style bundles with a Contents folder. Only bare Mach-Os and well structured bundles qualify as _nested code content_. Non-bundle directories in nested code content locations will cause an error when signing.  The `codesign` tool will only discover _nested code content_ in the following directories:
>   * Contents
>   * Contents/Frameworks
>   * Contents/SharedFrameworks
>   * Contents/PlugIns
>   * Contents/Plug-ins
>   * Contents/XPCServices
>   * Contents/Helpers
>   * Contents/MacOS
>   * Contents/Library/Automator
>   * Contents/Library/Spotlight
>   * Contents/Library/LoginItems
> * If any code (Mach-Os, bundles) are located outside the above listed locations they will not be signed by the `--deep` option
> * Using  the `--deep` option on an iOS style bundle without a Contents folder will not cause an error but will only sign the main binary of the bundle.
> 
> When verifying a bundle, this option specifies that any nested code content will be recursively verified as to its full content. By default, verification of nested content is limited to a shallow investigation that may not detect changes to the nested code.
> 
> When displaying a signature, this option specifies that a list of directly nested code should be written to the display output. This lists  only  code directly nested within the subject; anything nested indirectly will require recursive application of the `codesign` command.
