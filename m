From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Fri, 08 Nov 2024 22:11:23 +0000
Message-ID: <353513.rc1835106877@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835106877
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/README.md b/pkgs/tools/nix/nixos-render-docs/README.md
> @@ -0,0 +1,82 @@
> [...]
> +Doing both of these during the build is not feasible, and to have an external command handling the Git history would require some form of communication between it and the build process.
> +This quickly gets complicated.
> +
> +The chosen design is a trade-off between speed, repository size, and contributor friction:
> +- Stricter checks always require more attention from contributors
> +    - Checks should be reasonably fast and ideally happen locally, e.g. as part of the build, as anything else will substantially lengthen the feedback cycle.
> +- Computing redirects against previous revisions of the repository would be more space-efficient, but impractically slow.
> +    - It would also require keeping an impure or ever-moving reference to those other revisions.

```suggestion
    - It would also require keeping an impure or otherwise continuously updated reference to those other revisions.
```
