From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile,doc/build-helpers: assert destination without a leading slash
Date: Sun, 22 Sep 2024 07:49:25 +0000
Message-ID: <343595.rc1770056028@nixpkgs.nixlore.dev>
In-Reply-To: <343595.patch.6215daa52004@nixpkgs.nixlore.dev>
References: <343595@nixpkgs.nixlore.dev> <343595.patch.6215daa52004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343595#discussion_r1770056028
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -86,6 +86,10 @@ rec {
>      , preferLocalBuild ? true
>      , derivationArgs ? { }
>      }:
> +    assert lib.assertMsg (destination == "" || lib.hasPrefix "/" destination && destination != "/") ''
> +      destination must start with a /

Would it make sense to name it an "absolute path" then ?

From [here](https://www.redhat.com/sysadmin/linux-path-absolute-relative):

> An absolute path always begins from the absolute start of your hard drive and describes every step you must take through the filesystem to end up at the target location.

Here's my suggestion:

```suggestion
      destination must be an absolute path, starting from the root directory (typically with a forward slash /). Ensure that the full directory structure is specified, and avoid using relative paths.
```
