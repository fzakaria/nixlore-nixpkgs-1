From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Tue, 10 Sep 2024 21:28:36 +0000
Message-ID: <341095.rc1752746407@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1752746407
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsteam/default.nix b/pkgs/build-support/fetchsteam/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +  }
> +  ''
> +    # Hack to prevent DepotDownloader from crashing trying to write to
> +    # ~/.local/share/
> +    export HOME
> +    HOME=$(mktemp -d)

```suggestion
    HOME=$(mktemp -d)
    export HOME
```
I'm not sure what effect the current order of these commands would have? If anything I would think it would lead to more issues as the exported HOME is not the same as the one in the local scope
