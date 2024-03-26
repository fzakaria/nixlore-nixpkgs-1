From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set OMP_NUM_THREADS=1 by default
Date: Tue, 26 Mar 2024 12:28:58 +0000
Message-ID: <299008.rc1539132344@nixpkgs.nixlore.dev>
In-Reply-To: <299008.patch.70fa188e175a@nixpkgs.nixlore.dev>
References: <299008@nixpkgs.nixlore.dev> <299008.patch.70fa188e175a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299008#discussion_r1539132344
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -199,6 +201,20 @@ in
> [...]
> +
> +      The default is to use threading for OpenMP but this would cause the
> +      document classifier to spin on one core seemingly indefinitely if there
> +      are large amounts of classes per classification; causing it to
> +      effectively never complete due to running into timeouts.
> +
> +      This sets `OMP_NUM_THREADS` to `1` in order to mitigate the issue. See
> +      https://github.com/NixOS/nixpkgs/issues/240591 for more information.

Small suggestion, can be merged without it:

```suggestion
      [#240591](https://github.com/NixOS/nixpkgs/issues/240591) for more information.
```
