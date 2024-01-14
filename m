From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qmltermwidget: Fetch patch to Lomiri's patch series
Date: Sun, 14 Jan 2024 22:08:18 +0000
Message-ID: <275475.rc1451812222@nixpkgs.nixlore.dev>
In-Reply-To: <275475.rc1451809451@nixpkgs.nixlore.dev>
References: <275475@nixpkgs.nixlore.dev> <275475.rc1451809451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275475#discussion_r1451812222
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
> @@ -38,6 +38,14 @@ stdenv.mkDerivation {
>        hash = "sha256-1GjC2mdfP3NpePDWZaT8zvIq3vwWIZs+iQ9o01iQtD4=";
>      })
>  
> +    # A fix to the above series of patches, to fix a crash in lomiri-terminal-app
> +    # Remove (and update the above fetchpatch) when https://github.com/gber/qmltermwidget/pull/1 merged
> +    (fetchpatch {
> +      name = "0002-qmltermwidget-Mark-ColorSchemeManager-singleton-as-C++-owned.patch";
> +      url = "https://github.com/gber/qmltermwidget/pull/1/commits/f3050bda066575eebdcff70fc1c3a393799e1d6d.patch";

`https://github.com/gber/qmltermwidget/pull/1/commits/f3050bda066575eebdcff70fc1c3a393799e1d6d.patch` just redirects to `https://github.com/gber/qmltermwidget/commit/f3050bda066575eebdcff70fc1c3a393799e1d6d.patch`, but I like the extra bit of self-documentation that `pull/1/commits` in the patch URL gives.

If you think it's better to not use this indirection, then I think I would prefer:
```suggestion
      url = "https://github.com/OPNA2608/qmltermwidget/commit/f3050bda066575eebdcff70fc1c3a393799e1d6d.patch";
```

otherwise you get this upon manual inspection:
![image](https://github.com/NixOS/nixpkgs/assets/23431373/f36beb8c-24b2-42fc-a608-152096c7ec8f)

---

As for them getting garbage collected, I don't think they ever get removed. Even 5 year old merged PRs from deleted branches still work with this. It would likely break if GitHub does the nuclear ban option and purges all of my opened repos, issues & PRs, but I'm not sure what we *could* do in that case…
