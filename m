From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Fri, 01 Aug 2025 19:32:47 +0000
Message-ID: <421047.rc2248730995@nixpkgs.nixlore.dev>
In-Reply-To: <421047.patch.0de77985b71c@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.patch.0de77985b71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2248730995
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7302,10 +7302,12 @@ with pkgs;
>  
>    gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
>    gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
> +  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };

This is a [discouraged pattern](https://github.com/NixOS/nixpkgs/actions/runs/15957240101/job/45005136359?pr=421047#step:5:170) according to **Lint / nixpkgs-vet** -- hopefully this can be merged as is and that issue can be resolved later, but I have no idea what the policy is and when exceptions are granted.  (Maybe we open an issue on Gradle requesting a move to `by-name/gr` as a sacrifice to the approval/merge gods? Or maybe a follow-on PR that removes gradle_7 to show that we are not _increasing_ the usage of the "discouraged pattern"?)
