From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Thu, 01 Feb 2024 09:33:59 +0000
Message-ID: <285223.rc1474112816@nixpkgs.nixlore.dev>
In-Reply-To: <285223.rc1472604878@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.rc1472604878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1474112816
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/special/fakenss.section.md b/doc/build-helpers/special/fakenss.section.md
> @@ -0,0 +1,77 @@
> +# fakeNss {#sec-fakeNss}
> +
> +Provides `/etc/passwd` and `/etc/group` files that contain `root` and `nobody`, allowing user/group lookups to work in binaries that insist on doing those.
> +This might be a better choice than a custom script running `useradd` and related utilities if you only need those files to exist with some entries.
> +
> +`fakeNss` also provides `/etc/nsswitch.conf`, configuring NSS host resolution to first check `/etc/hosts` before checking DNS, since the default in the absence of a config file (`dns [!UNAVAIL=return] files`) is quite unexpected.
> +
> +It also creates an empty directory at `/var/empty` because it uses that as the home directory for the `root` and `nobody` users.

This seems like a change to make in the code rather than the docs. For now I could add a note to be careful of this detail, what do you think?
