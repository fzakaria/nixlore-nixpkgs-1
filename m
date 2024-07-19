From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph: init at 0.1.9 python3Packages.langgraph-sdk: init at 0.1.26 langgraph-cli: init at 0.1.49
Date: Fri, 19 Jul 2024 23:57:45 +0000
Message-ID: <328540.rc1685160648@nixpkgs.nixlore.dev>
In-Reply-To: <328540.rc1685124774@nixpkgs.nixlore.dev>
References: <328540@nixpkgs.nixlore.dev> <328540.rc1685124774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328540#discussion_r1685160648
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "cli==(.*)"
> +    ];
> +  };
> +
> +  meta = with lib; {

It's unfortunate that `nix-init` is barely maintained at the moment.

There are numerous [PRs](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+%22remove+with+lib%22+is%3Aclosed+sort%3Aupdated-desc+) aimed at removing `with lib;` when placed in front of a set.

Technically, what you've done is fine, and I completely understand if you choose not to make the change. However, it's important to keep in mind that `nixpkgs` is a dynamic and constantly evolving repository. Practices that were acceptable yesterday might change tomorrow.  As a maintainer, I sometimes find it challenging to grasp the necessity of certain changes. For instance, `with lib;` is commonly avoided in front of a set because it merges the set's contents with those of `lib`, complicating static analysis and creating hurdles for newcomers. While using it in front of the `meta` set might not cause significant issues, adhering to best coding practices is still valuable. For this reason, I prefer to see it removed, in alignment with the efforts of many other maintainers.
