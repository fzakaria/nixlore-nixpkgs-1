From: "jzacsh" <jzacsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: breakpad: src/common/module.cc:194:52: error: 'find_if' is not a member of 'std'
Date: Thu, 02 Jan 2025 04:24:23 +0000
Message-ID: <368994.c2567274392@nixpkgs.nixlore.dev>
In-Reply-To: <368994@nixpkgs.nixlore.dev>
References: <368994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368994#issuecomment-2567274392
X-GitHub-Login: jzacsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   nixpkgs.overlays = [
>     (final: prev: {
>       breakpad = prev.breakpad.override { stdenv = final.gcc13Stdenv; };
>     })
>   ];
> ```

This worked, thanks! (and thanks outfoxxed too; can confirm: things are indeed building again with `gcc13Stdenv`).
