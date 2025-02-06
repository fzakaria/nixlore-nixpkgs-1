From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zwave-js-ui: SystemCallFilter too restrictive
Date: Thu, 06 Feb 2025 22:20:10 +0000
Message-ID: <379850.c2641209980@nixpkgs.nixlore.dev>
In-Reply-To: <379850@nixpkgs.nixlore.dev>
References: <379850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379850#issuecomment-2641209980
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting it to lib.mkForce [ ***@***.*** @pkey" ***@***.***
@resources" ***@***.***"] also clear the error message?

On Thu, Feb 6, 2025 at 9:54 AM Jakub Okoński ***@***.***>
wrote:

> Nixpkgs version
>
>    - Unstable (25.05)
>
> Describe the bug
>
> My zwave-js-ui crashes with SIGSYS, I think in fchown?
>
> workaround is systemd.services.zwave-js-ui.serviceConfig.SystemCallFilter
> = lib.mkForce [];
> Steps to reproduce
>
>    1. start up zwave-js-ui
>    2. Configure a device
>    3. Crashes immediately and after every startup (now that it's
>    configured to use a device)
>
> Expected behaviour
>
> Not to crash and for the server to keep running
> Screenshots
>
> *No response*
> Relevant log output
>
> Message: Process 82653 (node) of user 64428 dumped core.                                Module libgcc_s.so.1 without build-id.                Module libstdc++.so.6 without build-id.                Module libicudata.so.74 without build-id.                Module libicuuc.so.74 without build-id.                Module libicui18n.so.74 without build-id.                Module libz.so.1 without build-id.                Module node without build-id.                Stack trace of thread 82672:                #0  0x00007f61a8d07dcb fchown (libc.so.6 + 0x107dcb)                #1  0x00007f61ac3050c0 uv__fs_copyfile (libuv.so.1 + 0x150c0)                #2  0x00007f61ac30589a uv__fs_work (libuv.so.1 + 0x1589a)                #3  0x00007f61ac2fc8c5 worker (libuv.so.1 + 0xc8c5)                #4  0x00007f61a8c96a72 start_thread (libc.so.6 + 0x96a72)                #5  0x00007f61a8d1a014 __clone (libc.so.6 + 0x11a014)
>
> Additional context
>
> *No response*
> System metadata
>
>    - system: "x86_64-linux"
>    - host os: Linux 6.13.1, NixOS, 24.11 (Vicuna), 24.11.20250206.f5a32fa
>    - multi-user?: yes
>    - sandbox: yes
>    - version: nix-env (Nix) 2.24.12
>    - channels(root): "home-manager, nixos"
>    - channels(kuba): "home-manager, nixpkgs"
>    - nixpkgs: /nix/store/lap5laq2kl6ncr4jqa28inp6xqqq8kcw-source
>
> Notify maintainers @cdombroski <https://github.com/cdombroski>
>
> *Note for maintainers:* Please tag this issue in your pull request
> description. (i.e. Resolves #ISSUE.)
> I assert that this issue is relevant for Nixpkgs
>
>    - I assert that this is a bug and not a support request.
>    - I assert that this is not a duplicate of an existing issue
>    <https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22>
>    .
>    - I assert that I have read the NixOS Code of Conduct
>    <https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md> and
>    agree to abide by it.
>
> Is this issue important to you?
>
> Add a 👍 reaction
> <https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/>
> to issues you find important
> <https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc>
> .
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/379850>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAB3ZLPTWWTZEMBRUHUK57L2ONZRRAVCNFSM6AAAAABWTX2O6CVHI2DSMVQWIX3LMV43ASLTON2WKOZSHAZTKNZWGA3DANQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
