From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-evtag: init at 2022.1
Date: Mon, 23 Nov 2026 14:18:14 +0000
Message-ID: <372317.rc4667033821@nixpkgs.nixlore.dev>
In-Reply-To: <372317.patch.adeea29b368b@nixpkgs.nixlore.dev>
References: <372317@nixpkgs.nixlore.dev> <372317.patch.adeea29b368b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372317#discussion_r4667033821
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-evtag/package.nix b/pkgs/by-name/gi/git-evtag/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    updateScript = gitUpdater { };
> +  };
> +
> +  meta = {
> +    description = "Extended verification for git tags";
> +    homepage = "https://github.com/cgwalters/git-evtag";
> +    changelog = "https://github.com/cgwalters/git-evtag/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.lgpl2Plus;

This is correct AFAICS, but the license for the source repository is complicated per <https://github.com/cgwalters/git-evtag/blob/main/COPYING.README>. I think it'd be good to have a comment here with a bit more detail.
```suggestion
    # Upstream repository contains multiple implementations of git-evtag, with
    # a number of different licenses.  The implementation packaged here uses
    # lgpl2Plus: 
    # https://github.com/cgwalters/git-evtag/blob/7c58b2021a066f1e552deeb37431bc70b6215d62/COPYING.README
    license = lib.licenses.lgpl2Plus;
```
